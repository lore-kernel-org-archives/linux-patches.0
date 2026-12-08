Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691866;
	b=fZz1Pk5BMUkKKX18UViJ9wWaD1AFzEHPTzE/3ebE/GgRYtFWHRiwQD3NM2xGcypDw9yo
	 FzLgk6U+15krKloeUDpNbdyrYfoV2fUsm+L6a4k7bA+4lIE87m4t0FWZlOflFWDN+dacW
	 ZYM5F3jCmmvkNeeBdv7pvG5dP3byVqDAYsMnLCQzgsn3QMVkapSQfdJAOL/1vSHSq3MLs
	 UbKsQ/Xgxasc0A4r2L7BRuQiaHQseejUq2uyJBbT4UpykRbCKRX4Ngz9RfEtWb+UMRUPK
	 317ZHDexv/m2v+5ybm55mOx/pcjqbW8iQyqDasegDV5XOobAbppZyO8vq9GrbHpTULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
	b=bS3s65VMYSqaXcQ7wqB3oN8y46Oh7iCcXa4IpxjxGlbE6+jJrUL9Wpko4bIJQ82oaZ3w
	 GcTc4E/vsgWJIbKfsf9zSPurn+pUra/Rmi6tAjO8bxbbyGjxNZ2cuwLq1ruBFQBW8R8uX
	 TJfeM+bEi20kt1xqgUOkH6QCnYIDEe6AGqHVOhFB+2knzR9ts6TRZBH4s0eXR1caPgSxO
	 naUd1AHNsm58jLIVfI3dWG2OzPY9tG49a+JzRzn6rji5hVaC51OTo45ULbkjdjXWrwXkk
	 ed+jPhHHhMBlMWZi+8TwbbHqipKOkKM9ZKDjVS/UvO0sc/PCiUa8H/6vGEwXb5ozZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=SFDVdHFC;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4265E606A31D
	for <patches@lists.linux.dev>; Tue,  8 Dec 2026 01:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4265E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=SFDVdHFC
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55c5b6584ceso30610011cf.2
        for <patches@lists.linux.dev>; Mon, 07 Dec 2026 17:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691865; x=1797296665; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=SFDVdHFCHD6q4coijpfoNvJnDrDxi+lmTggcyKBgSXCmOCgeuOlagmbvG7/Y8U7op+
         gc0y+NZf7YGEnlnHyMnvEHz5suaV41gwfrGRQer+QuB36hw3gIfxMCUSk3GzAR1ykmdd
         1lhSfCBs9sIMf5QoVZaphStYZiwZBgKZ1C4eHFkANNz8RBObte1S/i13y6lB0WMOU2m2
         RhwYW/Cn05hBo/0K33hbOLWp9GE9iBeEVKpw2bYBfwunVsno+wQqx6gJv4qaOyGs0DsA
         tIYbone7CpAPwCigK9d5hE4PazeEEVKAeHS9v3Ycr4PanHbBS6wZ70jPDp3zHMvII8gx
         gEaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691865; x=1797296665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=g0DZFm8b17B4z0Xp8+bZQTVnpeLJUMFMi1ZrmPSNX4Tz5Qka3lAfT2yqAH9/P4J7Wz
         +0cjcQ7BqWJP2mhEzotr0HBoWqGQsCG2L9Kqbe7MtrlTSzQ8Sxe27wh84SmecF/qqChB
         +dHvnHM8hvlZ4LUA/9ueW102wNsrXEIYrMIgQ13zqOX9+N4ExSUrM54sLb6mHBzCWFeC
         3ADqbQqRG+m2oNmEmAxawa++9yVWldFcvSDg1MQhaAR9nhxLDjs5Jhce4uvPCv220OLP
         oeP3GHR2tOGvrryADGXWJN0RjegugoXdNChzHqrkAmWi0NbsCqDbsa39FzWU5YXKPJck
         As4Q==
X-Forwarded-Encrypted: i=1; AL+hErFXX+GJ6gbqp9SIr3navfLgdVZJLXlG5+7Ey62TsNHkrqXQe8D+98+kcFeiYacIooYssJ2afRIL@lists.linux.dev
X-Gm-Message-State: APuU4Z+YMO7L+TX3bNDDv2caImDdFRd2rtxJIfzHXMlO11xEvxwOumnT
	eYMubyHb9lceKhz9URBRL5gOtgutyqbJZCqX/Ty6nnVKGWdfe2LYi22Hea9CJ+ob4Ow=
X-Gm-Gg: AZFdTZc+tyxMUvZEVBAZRn1rpt1EWje+GafA7TbrHOU17W65GJqX2IwMf1eKtWA8G10
	Gi4NBRpplxdakVTOij6HemVj6VHeE5v/s1n7FM+xUQ39qYb4jFNMYaskBd9Xy+JckyDQjhDTyI9
	A3zxq1FloZyRDVC5vuIznJO/hMcutMXb+Dd3IUdirLnZ4caFSQuI/IOhoqcbxCJgDR0OMTXOx5v
	wHwZAute3aWpZ10Fza+Tshz8A2Cfgy9TgH1O2cgXw2jwcaRXyWPJyqq8P4+Z9XHmi6XptiYe8XK
	MYJiohi+UyKQ0ArBq3AOtfmA6/LsSeEIGwqPl/bDYA7Cj9SKolZYTc9GoxF7yWRIE/ZC5X7dTy1
	eY/ckUxIHL5Clc/bB7D2LfffyBnsEe9Kbx5tElo4KgMLnDaXuCHa1PrbpDzjl3wGyddNDLyRxxE
	OCXLpz/xiAjFsf5n92fX3YVqTXnVn8si0TEkuEScjeSZbG/MPsBDkrShUQR9hZe5F/nEv8eRx9v
	GpltMZxwWpEuxsMy6ZTb4sj59RpeCsj6P6bx5j5mrgK+DHzVfIF1s20zH/Bq9rJC2oytqUUMoCL
	QlIWMlRzfdx7XI6fxm9JZ4Wmthy4e7FU3qMy5wsQBLBUKLAj5Pk0iVsdJX3Cw3VkZopeM1fM3jh
	/wcV3XivUIQ==
X-Received: by 2002:a05:622a:5c0d:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e3896b2c7mr181468671cf.17.1796691865151;
        Mon, 07 Dec 2026 17:04:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm103669971cf.9.2026.12.07.17.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajd1-00000001lVc-1rh8;
	Mon, 07 Dec 2026 21:04:23 -0400
Date: Mon, 7 Dec 2026 21:04:23 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261208010423.GS1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
> > From: Jason Gunthorpe <jgg@ziepe.ca>
> > Sent: Saturday, December 5, 2026 2:05 AM
> > 
> > On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
> > 
> > > I didn't follow the attestation part closely, so may need more background
> > > to better understand the open here. I vaguely remember you gave an idea
> > > about returning a ctlv fd in vdev creation, but not sure whether you already
> > > covered all your thoughts there.
> > 
> > Yeah, that's a bit separate
> > 
> > But you can imagine the system as a tunnel,
> >  1) The host gets an attestation FD it reports SPDM information and
> >     the host accepts it
> >  2) The VMM gets an attestation FD and it gives the same SPDM
> >     information and maybe a bit more, scoped to the VDEVICE, not the
> >     physical device. So collection actions on this FD (only) cause
> >     guest visible changes.
> 
> so this is expected to be collected only when the vdevice is unlocked?

I don't think it matters, guest can do collections whenever it likes
after it starts.

> >  3) The guest guest an attestaion FD, and it shows the same
> >     information as #1, in the same way
> 
> I guess the info is closer to #2 instead of #1, as the guest must know
> vdevice-scoped info e.g. the tdi report while #1 is purely spdm...

Yes, the TDI report would also be present.  In theory the host could
see the tdi report too, just nobody will implement that and it seems
useless. The extra things on the #2 FD should not be presented to
guest userspace, which is why I pointed to #1.

> > The attestation FD is reflecting standards based stuff, so it turns
> > out all the vendors have or can align to it, in all three
> > presentations.
> > 
> > Then there are four attestation ops:
> >               Physical                  Guest
> >  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
> >  start        KEY_EXCHANGE .. FINISH    no change
> 
> 'no change' implies  no-op?

yes
 
> >  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
> >      	      				TDISP INTERFACE_REPORT
> >  accept       Load IDE Keys             TDISP RUN
> > 
> > and the device trust sequence:
> >  trust=full
> >  bind         pIOMMU to DMA             DMA_ENABLE
> >                                         vIOMMU to DMA
> 
> why is DMA_ENABLE not required on physical when transiting trust
> from none to full?

There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
command to the secure monitor to permit T=1 DMA.

physical uses the pIOMMU driver to enforce this.

> btw how does mmio accept fit in above sequence? I can't tell
> whether it's relevant to attestation/trust or free to be done at
> any proper point in tsm driver.

I don't know we had that settled, Ankit had some sketches.. AT some
point along this path we have to validate that the guest understanding
of the device matches the trusted understanding and check the
interface report.

That can be done wherever it is convenient after we do accept.

> > I don't know how the VMM will relay the TDISP locked/run ops right
> > now, but the guest/host side seems to be working out.
> 
> seems relay is all via vendor specific protocol right now, though a new
> discussion just arose on whether to standardize it in another thread.

Yeah, but it seems like AMD has a "forward encrypted RPC" as their
primary protocol, so it is different..

> > This is also convient because the session binding from LOCKED -> RUN,
> > that proves nothing unlocked it, is contained entirely with a single
> > FD under a single cookie, which seems much more robust than what we
> > had with sysfs..
> > 
> 
> btw there is one open (not sure whether it's discussed somewhere). Do you
> expect this LOCKED state recorded in struct pci_dev so other drivers (pci core,
> vfio-pci, etc.) can block certain operations which may change the locked
> device state as defined by tdisp while a device is LOCKED. 

I was not expecting to have to do this? If guest userspace does it
wrong they get to be sad.. The driver trust level is the tool to keep
the device isolated.

I know the host has to do things like revoke the MMIO, but what else?

If the host is buggy and plonks something then falls out of LOCKED/RUN
then host is buggy.. AFAIK nothing happens autonomously so the VMM
would have done it?

Jason
