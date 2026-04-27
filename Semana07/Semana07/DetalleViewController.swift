import UIKit

class DetalleViewController: UIViewController {

    // Outlets: Conéctalos a tus etiquetas e imagen en el Storyboard
    @IBOutlet weak var imgCultura: UIImageView!
    @IBOutlet weak var lblNombre: UILabel!
    @IBOutlet weak var lblRegion: UILabel!
    @IBOutlet weak var txtDescripcion: UILabel!

    // Esta variable recibirá la información
    var culturaSeleccionada: Cultura?

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // El signo ? evita que la app explote si la conexión falla
        if let cultura = culturaSeleccionada {
            lblNombre?.text = cultura.nombre
            lblRegion?.text = cultura.region
            txtDescripcion?.text = cultura.descripcion
            imgCultura?.image = cultura.foto
        }
    }
    }

