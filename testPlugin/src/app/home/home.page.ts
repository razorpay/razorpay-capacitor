import { Component } from '@angular/core';
import { AlertController } from '@ionic/angular';

import { Checkout } from 'capacitor-razorpay';

@Component({
  standalone: false,
  selector: 'app-home',
  templateUrl: 'home.page.html',
  styleUrls: ['home.page.scss'],
})
export class HomePage {
  keyId = '';
 
  constructor(public alertController: AlertController) {
  }
 
  async loadCheckout() {
    if (!this.keyId.trim()) {
      await this.presentAlert('Enter your Razorpay test key ID to open checkout.');
      return;
    }
    const options = { key: this.keyId.trim(), amount: '5000', description: 'Credits towards consultation', image: 'https://i.imgur.com/3g7nmJC.png', currency: 'INR', name: 'foo', prefill: { email: 'void@razorpay.com', contact: '9191919191', name: 'Razorpay Software'}, theme: {color: '#F37254'}}
    try {
    let data = (await Checkout.open(options));
    this.presentAlert(data['response']);
    } catch (error) {
      this.presentAlert(error['description']); //Doesn't appear at all
    }
  }

  async presentAlert( description: string) {
    const alert = await this.alertController.create({
        message: description,
        buttons: ['Agree']
    });
    await alert.present();
  }
}
