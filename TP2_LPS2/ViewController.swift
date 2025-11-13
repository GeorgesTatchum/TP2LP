//
//  ViewController.swift
//  TP2_LPS2
//
//  Created by Georges Gaetan Tatchum Fotso on 13/11/2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var labelTentative: UILabel!
    var nbMystère: Int = Int.random(in: 0...100);
    var nbTentative = 10;
    final var nbTentativeMax : Int = 10;

    @IBAction func devinerLeNombre(_ sender: UIButton, forEvent event: UIEvent) {
        if nbTentative > 0 {
            if nbSaisi.hasText && (Int(nbSaisi.text!) != nil) {
                nbTentative -= 1;
                if(Int(nbSaisi.text!) == nbMystère) {
                    labelInfo.text = "Félicitation vous avez gagné en  " + String(nbTentativeMax - nbTentative);
                    labelTentative.text = String(nbTentative);
                    
                }else if ((Int(nbSaisi.text!)!) < nbMystère){
                    labelInfo.text = "c'est plus";
                    labelTentative.text = String(nbTentative);
                } else {
                    labelInfo.text = "c'est moins";
                    labelTentative.text = String(nbTentative);
                }
            }
        }
        else{
            labelInfo.text = "Vous avez perdu !!!!"
        }
    }
    @IBOutlet weak var nbSaisi: UITextField!
    @IBOutlet weak var labelInfo: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        labelInfo.text = "Deviner le nombre entre 0 & 100";
        labelTentative.text = String(nbTentative);
    }
}

