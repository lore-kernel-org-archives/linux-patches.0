Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830096;
	b=TtooLc5XskNQ0pXNaFD43Sr4/m3YXDKn/morqVepK+KaAgyLTpfWeGobPTVZeeQL/9wU
	 7fdrEkIEPXyy4GPTfjtuLFtdZ4UDDBxOdulesjlN3JXJbGcnTdb0yFAiVmTYdYmz76Dc2
	 z0+okGdxto8OJZL5paIX48qe1uqzizf9WiQWCX3/cJ6IoIIYhOKYQLvNGBo9iQbVDgpEl
	 R0s3g4/cNH8eRkmOxDKXTltOhBhvb+QxK+4Xb3uo0gnfOYk1mzw6KwN+uiq6OhFuruGGX
	 03MAHDHgdHfqJg6K6lSvXZAYwEjqWi2beTnmmwPJJ5eVxJsJJNPT43bwmdsUINxVFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
	b=BPDLPHuIiTrmVRMbJxQcBg3c4ne1ukgWYG9s9HEg5RNNwSj0/3w9v7Hgjs53Fu75a+uE
	 4zaA6VZgA4933pG3vnj7FFdzWTyroWSoYH1vbyy4gPcBeClAVhpZhlER+a0kUIoDvhZZm
	 znerLjqe74P96Y1VMbF2lCwi/Mx37wT/waM74zqcqqAu+4hdVmrLv4nQBGtb/zv3UPnTd
	 aauim1t2H2ojAnai11cqbQwUkpydHw6fHdTfzNBPmhCawoBqvFX3SLc1XKZmlv/yftVBE
	 m0adHFtYEbAfEJ6LajCh10n2s4E+PQ39cynjBaGtzp2BbFAimnyH7QsNvMDjD+o6x7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D78606A691
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 15:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D78606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=PhoiqWnb
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94960131b30so73122985a.0
        for <patches@lists.linux.dev>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=PhoiqWnbWVlXNO4XQzLqTFvXegMjhe0lwjnJoIlzjCMH/hw2dHbZ9v0qINfMhcRx0k
         27ABPlWFQJd40fedCQE08XKQLh54PIBVijkBxs4tlKqgNTuG1zTshlJBRI3C3NgRm7GD
         AOTZa/DE2x1yMerWfwTrboaspm+t2IpcjZ6fA1S9C1LH//z8dNxQUnaYTfGtfqmJZryJ
         M0SdCblNJLsFqIDUEeEJAwu4DUEh0CZbqL7s8HcPZmx+2PzQ0ACavKoaSE82eryzX6AY
         ALj9usW9P2pDXN9z6OQGmWLNyH7dI6Zl0lwKwF/2N3X+Yl/VhBzltvhiKULmntUFmwrS
         9SUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=0JBA5L20ciL4Q0O2hiB3q/amYhXi5JXtnMVMfzPFXhQ8/RoAjq4je20PVXaYIXvlhn
         X4ftgjGX+QHpxxgnTTiiBw59xAmHcdygyIO7OoxD3i7kLK8S474and/mwD+CBAjIwu3l
         vgURhCmi9OTPdjSSlnkJeXc4GiPCUTxUY1PVvQXfXi1ypFAE5RRxtVWTUTroeebJk3+/
         D/XBqDGSP9xp5rPS89om6scxvgRsjXhJ7LEcgnxB3mZE+FWe3rYg/O0d/+AYIOoHzKge
         YRtS/6fRKtIHpT42vlYiRydL3IIxDK7eClVmgx6YrZOr8CDx8HzocKi8Fr/RYvh2NeR+
         gqYQ==
X-Forwarded-Encrypted: i=1; AL+hErG4wFGdRAsRmCDMVQthW5+vQucph42ZSq6JysCxOlfyC3yQa/Kk8K7USv7RRBNHfos8GuLUKhYd@lists.linux.dev
X-Gm-Message-State: APuU4Z9vMmFu1EEC/a/PAWM2i9xEIPfpVtXUz4Dom5i9uOtB+gX7Imaf
	AWxA1/7Q0+eUGE7h76G/7WvzdIGYQeKcBVcLG/zEdtpgJu78gYAo5TYFoWi2EiHHnzg=
X-Gm-Gg: AZFdTZffJeFjyC306dfTrEThox4PYQT25aRlPwD0MpgqlIHSrlAoIqOoJgcLpsAFXJm
	N3y1RFRSd/Y51bHkqvfj2WHy42A13I+mzVQEiCerBMuYwFRwLecMIGsa7S4XzcgeaDB38DYWYUq
	bOIPpCyfRPmnwJb4jm3ramxtGIlDBLhkw2tbSBWyVxQteKhVqVyCJ7J2PPz2Zs1wfOLu5pLwXOv
	p6YkRhXbS557sqh+vksYUmtqsvqGR0HtzW2DU7ETpEroXcVm8JTfXTu8yzI8HUTEv95BnICr3xF
	BVRahDwAhpa2JJTZTje1bYm7BvSKKuK/WZ9zm8JXyXEgqw6gq6kS8SFzqXORq2jdoGmPjGInf1K
	KLxunumud0Zo/JguDIdvJiPVFcYryVQTYivoYiZwn/DVRQ5JkBlfBsYzXlajLI0x5Y5guR/NIFq
	bY6dZkXTdr6hUfAy4xVpla/wglkOiLgOoLQZmvmQ9QF15rq2jlFZYffiB3fkzMc+OkNByAKRTA6
	Tu8cZEgYUGZiEtoxUzhjj5NpcphN+9WSNj+GxYcPggVouMmxYJco7qIP9vK7smGfF4w8cNA8HHD
	gfIrbETl6w98zjq5tjjidh/ndtHX3McjpDpDux2FRLA9KU8/E3HSvRgXew4UxuCLGA2kcU2yLB5
	HrU7BHXyJ
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason
