Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313266;
	b=e1N5HG+gm5m8/FhO5aOt0yPAnSozBBAmDOI01MASvX9dxvbUPqdb5huUZtVVy1LOSiEo
	 PqyPDxKFllpNYlvOxq5f6JHNvlgh1BaHeYLaChi4Rghi3wuyWyygximFEBPdW45Of6Qt0
	 /rHQDxrXxjJZBHAPLYU8n9eQPzrTR+lT+xE8LWw6FeU+zRFkhB7FYwwz/F4j2dPEA1X1k
	 VuFAHmHS97DBqU204iOSuTu442KVCi48RZTVvQxyV8JC+bj++sMef+0lCPgzPOIjfzhdQ
	 u9rUki8/UyKu0mqpgM4kSXruJ1nCoch936bS9oxv4Q1NOnYokrE3cCm69nxqssytCIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
	b=qFDsGT8mYtpQpp+yJd3YI+bmXjtglgEx//uguwYSAJNR8wPF0reVSjAUA1BKmkwzfXRZ
	 86LBTWeqeG0nOSDcLKoeU4HRuJ/L5g9ZWy3d1qhTHZgy6t3asOcE41/UUJyG9eq8VF8xI
	 UNzKNGEZ6mXMo5noLJM5fBoNb9mnX1G+WPlwe5L0XvENytY6a8tM3s5XrET0/5qcAgXNQ
	 2+Zd7D+ITx65Ah9fR3aViA7Xw/4YmqNv/U9L68BWhqOvuHmWpbZCJ44oab6aSePdQ5li1
	 88lqD4MzdHczvsoNbrj4zQo6x8WQjSxNssEt2Ex4WnccQji//wgmSZo4P9bohGNumqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Vmu66CtZ;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E79606A332
	for <patches@lists.linux.dev>; Thu,  3 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E79606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Vmu66CtZ
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6df5e315bd1so11944327eaf.2
        for <patches@lists.linux.dev>; Thu, 03 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796313265; x=1796918065; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=Vmu66CtZAgprwmsYlPq2/VuYuXL6844wFVAUHTRWljqBJZ+bwdFmrttMiaQMWJcYbH
         fH3T6HnHix/oK9mMsgaFWAJklQxS3Y5hNCnm8jMQBaZQKBFQnfsg9t7/uzFLhyyhbsny
         YunEMWe9D/80vSTPfo0pZowbwNv4YiUE6QL5lfZj4mto5b6zBTs16afEVsd8jYBpMuzc
         348AMugvBw0v0qgw2sEVnSFz79wbmGLQ71m7owNFLqrPK83O6Xy2vR9m1/IkVkP/SQyJ
         8tSndRrtsTA1U+ZLvT1UIsJ1P9JV5xDk+BOg1C2OLjURSF6+JatxzmgcqdD1HRo6jsYd
         QsRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313265; x=1796918065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sz+pQscpCDbXO8ZpHWmdGt+UMRpv6qg2VFIcgi7eIwU=;
        b=l2okkeUgm+oBsXvDwEZ1GaGTW7t6BCMny14SVxPDmZ4jIvYASDz25dl9aJQ3TzZG49
         BzbJ1aGwgaV/gMZUnT3raJPNEliYpUxM5K7unvjLTqWAkhNWctCbqWLkFBV3jc2QfMEh
         Y9T8a4E4548uwfX6bbkDROuSOiL0P6SEK+VhJKMMpZrFa0xu2kdDaMyqSJ07Ez7ywq/D
         mKq3FWj4sy4cf5Pt0nkxFf4YQD9TNdCGjEAp493H1kZtVsO0bXoHR7KuhQ7R0onKGGeO
         m6KJoY3Q23i7x3+sbC1Cx4uL7G7GhhprlAeWBW8WgOVJhzcoenEEUa+UC0Y+JaUqWg5Z
         Xnjg==
X-Forwarded-Encrypted: i=1; AL+hErFNtOojEIkHenPehFanl3/lI0CPaJB0PVJRcQpz5149UpTTtm92LoH6pTx4V0ojsd17nj3Dg439@lists.linux.dev
X-Gm-Message-State: APuU4Z8Z4PUA7S9rhNRziHtHvXlqw5tYcSbLfqn3TgUa8z/i/4ztQwRV
	i/6L+yH0pLdCPiBlfCMgiuu83aJMkUVh90MjXioQQVb6wz/CMmqGSyacofG2ndPyc2s=
X-Gm-Gg: AZFdTZeS/9Ym6OQCaLvBtzdA4Bczzoi9xmVxMJBG8CYsCVF/caZwBquivAZLVf1Pzmh
	XyNdaMUC9t+vFpPVMbIVJgREDGxqlLdVUJZGOrIWSVnmyHS70+L4HFAn2DzVyJtPpGz4fsWS60X
	oNe/Ga+86/jwV74jr+5dwMVx0ya3z3Xumx7TDaPkkALX9UItzdk3rwMJ0JX/G6xRAKcjtBaohOn
	qekDJ0YG5DE9Itdgnl9DkRMuzMilkRqrzzEs7bovRMDqrWvI0rukzslo9cY5WXyyFDYd9560wTg
	d8cw1sdHz15ijS1Co2xXC8uhQotP8JDDsCxZS39uATkWyzqkB6r5bIgkfxjzwhIbGcuqQb7w/4t
	/5RvlmC1+rrbdrW6xA2TOrpYk4XrWxEAbrshB2Di7QYfur/C4W64DLY8mtxuDmj1hBktehS10Qr
	IfBWBJ9oAq3HFZ/COWbGfE6QNtsnI1BNgvxNELLXQmmZfMYI9A+b01ePwHy7qE4IoN5MLeiuHoM
	lx5dMEhXWQm3nWkSq5JRqniRO1ziZ/39JjP26W4VQOqo4UciXwNs8tyZkFMrMt7/Q7eeXC5n4SM
	5mM=
X-Received: by 2002:a05:6820:f02b:b0:71b:8238:4e2a with SMTP id 006d021491bc7-71b82385497mr25678773eaf.6.1796313264674;
        Thu, 03 Dec 2026 07:54:24 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b3806fc45sm30723607eaf.8.2026.12.03.07.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:54:23 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ98Y-00000006nM8-2ptm;
	Thu, 03 Dec 2026 11:54:22 -0400
Date: Thu, 3 Dec 2026 11:54:22 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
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
Message-ID: <20261203155422.GE1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:

> this patch and next intend to put that constraint only on the legacy usage,
> probably based on the observation that there is only one tsm in a platform
> so one tsm viommu can support all kinds of devices behind different physical
> IOMMUs.

That won't be true for ARM or AMD. Any viommu that has a direct
bypass command queue to the guest must have viommu 1:1 with piommu.

For these tsm cases the viommu driver should be selecting if it is
compatible

And maybe that is the proper generalization, make all the drivers work
that way and the physical drivers simple always require 1:1

> We have two options here. One is to inherit the current uapi definition
> for tsm then abandon this patch. otherwise to not break the existing uapi
> we'd better introduce a new viommu_alloc flag to explicitly mark the
> viommu as CC type which then can be defined with a different semantics
> from legacy.

Not sure I see the uAPI issue? The VMM basically needs to know the
rules for the viommu it selected when it selects it. If it is a 1:1
with physical or not is baked into the selection, I Think, or should
be returned by one of the driver's GET_INFOs ?

Jason
