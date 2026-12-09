Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822323;
	b=Bgyf1vy+SuMnq2ReJ4RC23bRTk+088m70bdIDK9a5gLhKCDcGKuVOOB/2CyXw48Kk2QB
	 W4OwgzJAUrIe4kSN4PTLQLR7bx1Pz2otJ6plP8SaHFlBPV8b4ZpRfgev4SPjCaQr+1Qso
	 fIVH82/K3HyzuIjj5iErWXYFAohp3AixsA7Kw9ecSN5GAmB9ZlSM5qVXyKr4dizzwCcQ3
	 M271wD+4vY/boKcepn/nP7/3btjMVDNFePSSEYVGgz4ewA7beSO+lScaMSDQ1pIaFRc/q
	 e88vmlQqtnQk0mQ0KPrUfh+NHGsgsjAe68ZPr7YTaBKan4IrZORqPthiFattDfaB2Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
	b=4ElUkqAe7mCuuyPV6vzCmH6HoeDFl5JjCQkaRDWD4Ijwx5aXf0RWI6RG5pkKyPDxJVnH
	 JBej9NyF9G28g5sEtKzg1XE5nQfbzYZXLzov3hvg2n4WNpo/vTzfg1c08vdKhlPyrtFOI
	 eTMMcuHCUPC4hM5F5juXIBeZDVG7U/xVIPjsqmQabXz+pkADtyrDqzqb5fUPWUbzDNJPm
	 XopEWFlgmsDoNoB3xBJQTMI8XYpbz9NueFdlZUzeL5kDSsmtdbzEEq9QQC0vOqcdULb1N
	 CSC1yaa6e2f72fo5mlZ2JqulnEdKad9Ad7n2k48/O8Zz82MfLAGCzJen5REW5xiOdcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=bH9fgcBT;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59D5606A32F
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 13:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=bH9fgcBT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55b8cd4e2abso8812851cf.1
        for <patches@lists.linux.dev>; Wed, 09 Dec 2026 05:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796822322; x=1797427122; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
        b=bH9fgcBT6sM7PyBypBKOKQfe4zso8ngKVqtxpB83Om+HMJk3+pMbMNR3WvHb6PPz1W
         j8eM/7FiPzZnIfQIx88AN7xDUwlkTwuz3zeetPP1CJm/fuhUXU0QR4Q3uNjwtlULMBAq
         v3J/O7udj+qUIGyiEk9RZdgzCNKAnFnk5M19YNfcDJkDDkyOcIacMd/6446bNugXOp17
         /19pki0wfCed2bJPh2V99DxJ6hTTrx0Gwb64mkfNx5SyP8XLqIioBO9pUJI0qGYs8xYV
         +OZ8WlMAqF4P2qdbdXCtiVDDiFSv66MZRIwMCLYra5ASxIxcgMiB2N/vPbxR6ULBeIRf
         6FPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822322; x=1797427122;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rb8UILeh1b0MBajY9wSvk0e33PsUbJjVvIFuS5+ZYF4=;
        b=y7bmYSw+YMI4BjfMAPqtvcbUueBVmEYCm0xU1FNqatvRYGuLd3GDzwod25HQmCsHTF
         BgAjyI45gf+1ryvZmKwsUFiEX2G6aJncHecNdLaggEs6P1+2Zr2lSWLlbqpQn7SQes/U
         N+/HPtF79jLEJFydqkPvFkHIzjedOIbXR9zE//LmfNqK7AiKRBpEoWIIzsylM3vuh+0/
         1gBKgp88iVW3VEzKj/BnBMxwW8GbCS5RDERzogDmEGaUfDMrjuxvJwM4A4JOrkg+vkhh
         rBRrKxSydeUBNIL3wWz/7zPZRGJv0HwgtwQGfDAaigUv/I8QAOr8QtOmb7zXfzzx5VZp
         ZJZw==
X-Forwarded-Encrypted: i=1; AL+hErEwXRKv5LT4aWvGnVc163WvBBjPtpLQiO59FsFTQ0E6DFRcMSZWzJo7gvSi/V2vY6r95uxE5m3O@lists.linux.dev
X-Gm-Message-State: APuU4Z/CzA9kxPx5vQqfxZqsLbv010G8uD1AmH7J7/xyrHZff/T4Zr6i
	OhkGikv4jZdkVLIWiJo3ENAYxR3Y2/34jiF3ppghi+FiQyNpdY+z97MgCNZoc2KqEGY=
X-Gm-Gg: AZFdTZeM/AtEYe1DKYma1u+W/S+KgTpF+8J3px5ePeuMxo+F0NzPWOH1vKIr2xuoCkW
	mWcYK4lAU6K+khuTVCBqPQHtyqZCSCC70wiCJXZApE2Gzu7PUBt+y3dd+7249j5mf5PHWobP8Rb
	uzOphunQAH/qJMs681oHFlgZpX8VsoSkUOorGt7NlDMx6I0U+vE30ZY2R7jpjB7yXIQpOrtAPeR
	8nwLXP+SyjpjTiWFzlOz+uFMQ1yfE/ITHNMB6ZkPAWZ/skDHarVmxDFfpJ4/xPPkHFC+O7AlKz+
	R6A7o9pYCLfHpSa1TGFx3qubMQF5VBbViK10bfdGbkSJUGGmkr6K3CKGx3OoJSOMmCLNSaiY/5F
	//sssKvjwqrpOOsUM9mF2h1kRIocod2qqcUBoLZcrI1lqdGYeUD5YjyvvMFgzP8LKjgu5Znojrq
	KxRZQs0mmWTzgCwdgZpuP671wPwOyEXRGOssi5GwL7Ti6T4YQ/ALFnMUftdiS4dlMc/dV2lue+L
	WRlrz2AS3FB3HlYFPLupanwNBMM2M0tdTzftOq1iL1fee+MUgbX3h966EOdcKfWJyqKm1qPxkIR
	o1ll0OOAGY5EHrQcD6igeSLAC37AO7fs6f3ngyg7DBZUmjyRJ6GjVQ9GXNZIY/W7dTTwmKR71BQ
	YyJ0/D0ItoLjXji7CuN90cfW/rUrZzg==
X-Received: by 2002:a05:622a:1ba8:b0:535:a5fc:3b53 with SMTP id d75a77b69052e-55e7da69de7mr33750231cf.63.1796822321786;
        Wed, 09 Dec 2026 05:18:41 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c230ea4sm21376181cf.2.2026.12.09.05.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:18:40 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHZA-00000006sxT-0HI2;
	Wed, 09 Dec 2026 09:18:40 -0400
Date: Wed, 9 Dec 2026 09:18:40 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Lukas Wunner <lukas@wunner.de>, Ashish Kalra <ashish.kalra@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v1 08/10] PCI/TSM: Add sysfs lock and unlock for
 guest-assigned devices
Message-ID: <20261209131840.GC1074888@ziepe.ca>
References: <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 10:57:36AM +0000, Reshetova, Elena wrote:
> 
> > On Tue, Dec 08, 2026 at 03:14:43PM +0000, Reshetova, Elena wrote:
> > 
> > > Guest can indicate to TSM directly when it requests a measurement
> > > collection, i.e. for example by inputting a nonce per TDI, aka
> > > TDG.TDI.WR.
> > >
> > > Again, I think we are in agreement on what should happen and what
> > > properties it should have. I just dont want to rely on host/KVM to
> > > orchestrate this and complicate that part of code.
> > 
> > I'm not really understanding this flow.
> 
> I will share complete flows a bit later when I got them settled internally. 
> 
> > 
> > At the end of the day the host needs *two* different ways to trigger
> > collection.
> 
> Yes, host will have a way to trigger collection for itself and on behalf 
> of a guest. And these will be independent collections not affecting
> state of each other. 
> 
> There are two main options to do this:
> 
> 1. Require host to indicate to TSM what this particular collection is for
> (host or guest) and potentially for what guest VM. 
> Based on this info, TSM knows what digest to refresh, etc. 
> 
> 2. Do not require host to indicate this. Assume any collection is
> for the host unless there is a secure indicator that it is from a
> guest. Guest can provide this indication to TSM securely.
> 
> I am saying I am trying to do option 2 here. 

I don't know how you can build a "Secure indicator". :(

> There is also interesting angle here wrt to guest collection (Alexey
> also captured it in his last email). Guests can ask for measurements
> any time with guest provided nonces and should get from TSM a digest
> covering it. Now TSM has two options:
> 
> 1. Provide measurements per device
> (what Alexey explained happens for AMD)
> A digest is kept per device, so any subsequent measurement collection
> from any guest on this device will update a digest.
> So, digest reflects latest measurement done on this device by any guest.
> This option is simpler to implement on FW, but would require some
> orchestration to ensure that guests dont DoS each other on this
> intentionally or unintentionally.

??

The storage of the guest digest must be 1:1 with a guest vdevice. That
is not optional. Just like we can't have hosts corrupt digests for
guests, you can't have guests corrupt digests for other guests.

I would expect that every guest vdevice is 1:1 with a host pdevice,
why wouldn't that be true?

If you are thinking SRIOV, then even the TDISP interface report is
unique per-VF and cannot be digested into a single PF pdevice. Let
alone the per-VF SPDM option.

I think you broadly have two choices, you create a unique pdevice for
every function, including VFS, then these are 1:1 to the
vdevice. Where the digest is stored doesn't matter

Or you create pdevices only for SPDM responders, ie PFs and VFs
implementing DOE, and then vdevices are N:1 sometimes. In this case
you must store it on the vdevice. However, N:1 seems problematic for
the "tsm provided nonce" option, you pretty much need digest storage
per function to implement that.

> 2. Provide measurements per TDI
> (this is where I am currently looking/investigating)
> A digest in this case would be kept per TDI, allowing
> different guests request independently and concurrently
> device measurements. Digest in this case reflects latest
> measurements on this device requested for a particular guest.
> This option is harder to implement on FW, but it feels it
> puts less restriction on SW layer above since we dont have
> to worry about different guests requesting measurements
> at the same time.

It is OK, but again see above about "tsm provided nonce". If you
expect a collection to happen before the vdevice is created then you
can't store it on the vdevice.

I still haven't got a complete explanation for what that customer
wants out of "tsm provided nonce" so IDK.

Jason
