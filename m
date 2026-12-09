Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828314;
	b=uU1E7a6hweHnslAoHUBSxMPNWEcMd5kwuIG9MXHYaM2Lod/VZ1LjQBesXKrfUaSGgZbk
	 g1BKm1E8yYCE00te9WYEMmyZtA6k3Q4TtR6u/I1GB7ezwAy3ql141Kgq9wHoNq1AkAz+m
	 uUDOkpzREFqw6o6+KpxyMdinH+YrV7wLQ1BwvZrVLsjR2rUabmUAqfcmteW4wupVF/lqA
	 ge3zg3raPCpQDj+xMI08qbIsxyrYRDg0PEbjBS/9iPuQvln0jk8uXt9x4akVb7mlMixeE
	 +ROjd1Tla5sgmRqlTDcbd7116otIIWZ4bgFNYA2OZtnbDceJMGG9L+nwO0ioQwGcSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
	b=RrKv3BynLl7rfVNASrogoZ/4N/WTkNoPAhTYOYZ0gP1JwQxJmPkCn6CZXYG7tsSkt43v
	 OfY0hzYlykF79uwR8PdwHgQqpgtPV8EumKApzXVsyRtMlLwD+VCMECU7RaXz3YGsmcmgB
	 ejLNI+gYHhVjowgNlGzdwGXxQFJ/mXhvBmCnNJPvVA64gRJH0IySqCJJRIJPaY0azl0/A
	 10X6ftJ2+4Kbl/TSoekkjd4U+itJccOs02l70FqHSIe5O/whGYNCWytpY80f+1fP95WeH
	 tHt8bcFPjPLOBNgrRmKtCAc8LdC9jsKg4ZjEeLl6a6O5NErjJkyyQvIBWWFeQjBqdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2026606A31D
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 14:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2026606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cDcQs+d4
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495c633eb5so68148785a.1
        for <patches@lists.linux.dev>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=cDcQs+d4qFFVVqf0N/hhNaQWxN1+BnodlUtrmenD6C7wgLuyFYgI7DUvRsgTZIQNjk
         ubpQdl/jUJsTAOjI/0CFBu24sCcMVPtRALuZrC12Wif5Ea8/JY+RhJmfjA9n4YqRlhJW
         tF3Gx2WG/3W27OQEqCHa+MVBMqmbJSLXBXkHg7Kmzo5RUmyc/f4uJTTnYd+6VLsltWI0
         VQCLFUuo0+DjZVDqMSI8ughqSFzGD6RNxX+xCquYhQ6oQoUYzx4DSdClR5Q1pvp9lxsW
         hRlBcRvHYnJ7HeaPpBNQocnH8O6wnYEkhKmJmMWXuizxrXhwuZtEM2xLdg2WZSeWUDPb
         MeoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=mCWveWwLy9nRsL73fmmSr5shK9v+Qh9/m6X9ioulaeE9Nk4VegHEcDB4sZaNSmsca1
         lqAIAKqnh/m6kLpTYw8WDR+4kYcf96aXzwkP5/mY59SWmJwrquRFoHfl7j5/OGCiLhma
         ZkQaJuYTfgA2PZJKdGxifWCT6r/UboAjCXZ8VHmBuPULcaHAuVRrB/mGnNPBL5/atGJf
         SZi0NoGgp3ie01U1phJDQLgYlWOAeRsWObJ/mb1d9QBI39ZGTtGFB3ALNisRZ8Rj7nbt
         15CtJJWlkNrsEDMk1RLOrht8upXoGQJMF0/YyldNwU/kyvG8GTyIm5/RPYJHPZeSuEjK
         fS7Q==
X-Forwarded-Encrypted: i=1; AL+hErFwDpc/AfxNbe+nuiQhScmUUaL4hC1ATm3Lb3LKIEN+x5au8ST8JAs4BmyySYjuMT/kajl/DKUr@lists.linux.dev
X-Gm-Message-State: APuU4Z/EAx+MHZCgDe57DvHUFm3P18MC4qmz1KsrPVkWn9gyZ1SB8a/1
	88EzOffxKJ9kWCKrBe9GQpTyeJIz5O2XxTKjZeCOLsna2rF/M98z2ZcHOodc87nJ08w=
X-Gm-Gg: AZFdTZcB8f+ju3VO9Iiwzj+fOfh4OpiSimlbv5h57GiD4kSzPfh6NArqB+ZgtaY22xK
	xfJ+3EllPDTDBY9O7QG8IFf8Hlaskn19ZGXjDUJLL69AmzDlpMHWOyRgSKO9RNhSMJXxdDLsx89
	eAHIJK0bwbRGZ5qv4m9ToWn4gjWqN/n/u61/iIfcM2cKydwTqpOOGBPC8asVYAqlL5MfeRBeoyM
	W2B3aEhDit7MqwyAq9gisZs/nRzH8LRm0JrCblYS1vjqXZz00Q57jwJ3x4U4x/r5FRhVajjGoMA
	ftzjIHJc/mzu9QSOoKMGW3xO6BSUPF+Pw9viZ5S4q7ce3H/8wL4PDa8nw585X7AGrpoJQZH3UsG
	yasuf/evUs1zZ21Jm/1dmcOUfcwr7SMWbgnzLNSi94Fo7Tplv7UxPwmLcCHPGqefM/sb+WboT6J
	88EN/nNwmXoyk16Fe12CgjJQj7YE3F42DQxMFExkUxKTYnzkkbaMTPmNRDBN7Uexnoc7EGMLTH4
	b25hwf7Xjo1U47iPkjIUkwQt8CAw7Wjha2FOnCg1IkXbkBuXmOMgKVvV30MDJ72kx32cFIjOHfK
	QwnBI/bRAkgDJ/SqophO+3Fqv8guhkZP22eO+XYNBEAAKkxGonC+f33/xdKFBeMJHdt0VeD99J6
	n09nmOyzjkdQanil2n4RmSRGPPjLzjw==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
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
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason
