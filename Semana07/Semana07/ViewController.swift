import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    // CORRECCIÓN: Los Outlets deben ser 'weak var', no 'func'
    @IBOutlet weak var tablaCulturas: UITableView!

    var listaCulturas: [Cultura] = [
        Cultura(nombre: "Chavín", region: "Áncash", descripcion: "Cultura del Horizonte Temprano, conocida por el Lanzón Monolítico.", foto: UIImage(named: "chavin")),
        Cultura(nombre: "Paracas", region: "Ica", descripcion: "Famosos por sus textiles y trepanaciones craneanas.", foto: UIImage(named: "paracas")),
        Cultura(nombre: "Moche", region: "La Libertad", descripcion: "Grandes ingenieros hidráulicos y maestros del barro.", foto: UIImage(named: "moche"))
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // IMPORTANTE: Si no activas estas dos líneas, la tabla aparecerá vacía
        tablaCulturas.dataSource = self
        tablaCulturas.delegate = self
    }

    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaCulturas.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        // Asegúrate de que en el Storyboard el Identifier de la celda sea "celdaCultura"
        let cell = tableView.dequeueReusableCell(withIdentifier: "celdaCultura", for: indexPath)
        let cultura = listaCulturas[indexPath.row]
        
        cell.textLabel?.text = cultura.nombre
        cell.imageView?.image = cultura.foto
        
        return cell
    }
    
    // Método para detectar el clic en una fila
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let culturaEnviada = listaCulturas[indexPath.row]
        
        // El identificador "irADetalle" debe estar en la flecha (Segue) del Storyboard
        performSegue(withIdentifier: "irADetalle", sender: culturaEnviada)
    }

    // MARK: - Navegación
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "irADetalle" {
            // "DetalleViewController" debe ser el nombre exacto de tu segunda clase
            if let destino = segue.destination as? DetalleViewController {
                destino.culturaSeleccionada = sender as? Cultura
            }
        }
    }
}
