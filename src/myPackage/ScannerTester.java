package myPackage;

import java.io.FileReader;
import java.io.IOException;
import java.util.Hashtable;
import java.util.Properties;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.io.FileReader;

import org.antlr.runtime.ANTLRReaderStream;
import org.antlr.runtime.Token;

import myCompilerPackage.*;



public class ScannerTester {

	public static void main(String[] args) throws IOException {
		// inserire il path-name del file di input
	  	String fileIn = ".\\resources\\input.file";
	  	
	  	Path tokensPath = Paths.get("src", "myCompilerPackage", "SimpleJava.tokens");
	  	Path inputPath = Paths.get("resources", "input.file");
	
	  	Token tk;

		try {
			System.out.println ("Test ANTLR lexer");
			
			// lettura dei nomi delle classi di token nel file .tokens
			// FileReader reader=new FileReader(".\\src\\myCompilerPackage\\SimpleJava.tokens");
			FileReader tokensReader = new FileReader(tokensPath.toFile());
			FileReader inputReader = new FileReader(inputPath.toFile());
			Properties prop = new Properties();
			prop.load(tokensReader);
			Hashtable<String, String> tokenNames = new Hashtable<String, String>();
			// bisogna invertire le chiavi con i valori...
			for (String key : prop.stringPropertyNames()) 
			    tokenNames.put((String)prop.get(key), key);
			
			// istanzio lo scanner passandogli un stream di ingresso
			SimpleJava lexer = new SimpleJava (
											new ANTLRReaderStream(inputReader)); 
			
			int nTk = 0;			// contatore di token
			int nWS = 0;			// contatore di spazi
			int nEr = 0;			// contatore di errori
			

			// attivo un ciclo che scandisce lo stream dall'inizio alla fine
			// richiedendo ogni volta allo scanner di fornire il token successivo (metodo nextToken)
			// fino ad incontrare l' End Of File EOF
			while ((tk = lexer.nextToken()).getType() != SimpleJava.EOF) {
				// attivo questo controllo se voglio scartare i token nascosti - de/commentare solo l'IF
		//		if (tk.getChannel() != SimpleJava.HIDDEN)
				{
					// recupero le informazioni relative ai token rilevati
					nTk++;
					int line = tk.getLine();
					int col = tk.getCharPositionInLine()+1;
					String type = ""+tk.getType();
					String tokenType = tokenNames.get(type);
					String text = tk.getText();

					if (tk.getType() == SimpleJava.WS) 
						nWS++;						
					else if (tk.getType() == SimpleJava.ERROR_TOKEN) 
						nEr++;						

					if (tk.getType() == SimpleJava.ERROR_TOKEN)
						// stampo le informazioni del token corrente d'errore
						System.err.println("Token " + nTk + ": "
								+ "(" + line + "," + col + ")\t\t" 
								+ "TokenType: " + tokenType + " (" + type + ")\t" 
								+ text + "\t");
					else 
						// stampo le informazioni del token corrente
						System.out.println("Token " + nTk + ": "
								+ "(" + line + "," + col + ")\t\t" 
								+ "TokenType: " + tokenType + " (" + type + ")\t" 
								+ text + "\t");
				}
			} 
			System.out.println ("\n\n\n");
			System.out.println ("Trovati:");
			System.out.println ("* Token:\t" + nTk);
			System.out.println ("* Spazi:\t" + nWS);
			System.out.println ("* Errori:\t" + nEr);
		} catch (Exception e) {
			System.out.println ("Test ANTLR abortito");
			e.printStackTrace();
		}

	}
  	
}
