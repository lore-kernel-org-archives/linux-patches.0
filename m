Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132055;
	b=NbEyp+ZchE9T/CwUtxr2Ew6jpqYnhAVC1gs6ro2xNUPHgNu2eEU015A9BAEB/+4Dd2cb
	 2TbIF7ydwKNrpqIJiLmgCwJkNafk9rga+BditDayCyYPCVAmnhimdAyMsLl6tIF8WZKSr
	 RGHor8GxleHWptA/wqE1NgAWfLQqhyE0D9HP1LaTZUGRRmwuLKR+t1pPDdAmD0lq+67FF
	 cyf6sZiwT8Sne+cEpq4adCe/AVawB1X1cN5KDTLhbHRRBX8WBLOPkzrzvfgqTDpFCoxm8
	 c5W/bQ02889ZAaFmoTIfY/WbGHKeOk+agKMsMhAYyCUiJ8QBAZeVZTakhoJYr/crU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
	b=Z9grp4BSe6oCoCXEBm+zhog6UTHglDTT9VMlo5L/9TWhDt3kXweZEWwlwpEER4/FQZu6
	 5hVUgRlOI5B5KdQXkO/zpckB4W3M7REv2+QABSQLRhnEJB7CV5Ap64ITLX3MTqdBNc97I
	 S/O1ob6lZvMTUpTuz5gqCaZp4GHtYNThBGsse2BQKjSdjag/7x9HKV11oAV9kC0fcMPgl
	 PcVyVRyVG12XPzCrPNAiaScz7QopnzmI+UaL9ESHMJLZqsUtc+MpLauke4AnCTkQNioCT
	 8UBjcnbPWaqUFI2kZz8nW8UpVTpxUtp1CbDqmK+uCRR+qrlelLYnJBy5lLgwMq7NMXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E07C1606A68C
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E07C1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=HbqPmFBz
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92182125ec0so61979896d6.2
        for <patches@lists.linux.dev>; Tue, 01 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796132054; x=1796736854; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=HbqPmFBzua10vvgQ0lmiq/A8Pz7sNsVh4FnxZfChLMJUCuPtdNwlAXn4JtdXhVqETx
         5WV+kfbLfkXvkYfkO4zg91AT3LfIatqnN1o0gx7IqfuGth4PorW5IdegWMUAqRzxAW42
         0BO0WI0QZ0zXoB8dlfHjK0LrJUPeKEp1fpvzUMMcS0r/DW9OJMK01ws0/boFoCzLjZcX
         2Z3KJKtzhV+yI01KUUZR0ldGsYH6oPhwANRPdnOIubc0fi8D+8mi4rNwllHRDKvELqX7
         O+W0y0K7/aUXASHuc2XpoLhwkAQJNuA0pH82hfAmG67scKFruaBPrHQsQ+kcJzqmuZi8
         wGiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132054; x=1796736854;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gb+GlhsqgT0L95+7y93unAx9DaB8iQ3xxO8JErluKpc=;
        b=h/19CUCga70yQp6Q4JGVAKJkUHVNhczMgBY7zMay3WWQ4qndQij8qk4RoOfCndEtnw
         h8gJB6UexHGVQKRL0RusiWhGDj15zj2+NRRhXn82mIWPejZeaN1hYwjyYG6W7sT35gIe
         v4rhssU0Yai8rN7JP+W3Olcv2dfCC/M7tFJ/qs6xh2vEmyCcGqv/EMifw66+emfCtmLI
         UqrK2dBdYjbTTrHig+N7XVwJD6cPdqwpKieMaRCTYm7BX8mi+gp3ICEF8Y57tldyf3nl
         MMnLXR3AGhi15beDwtsqRHfYCSb4zaLkQ6uzDzBknI6D4KQK9sRR3sMO2eZ425Aj6PbB
         RckA==
X-Forwarded-Encrypted: i=1; AL+hErFFbEKMov+/8X/6M1ScWGNLRfMVshNKzO40OTwp8OcXcxpuxMtx66s20f2PJw/8mfoersEMUUfT@lists.linux.dev
X-Gm-Message-State: APuU4Z9klPetc1Ko2yfL70v8lZECWP3wvLHCVyVvrrd59AGQlFE1kcC9
	pDe1zqcFRWW2GxmkvtDBy4QoiCxhBatq+wLJL4Cjj+RJQtoKqc+5FPuV/bBJlZZknvw=
X-Gm-Gg: AZFdTZe72wXlBVV8i3Fs1eh2gncXcpx/NJT3KTbGE8hRja/97YsPr7fcQvLya4KSkVm
	VPCT4KghoozUD0AQHF4nPjfwbRotTHR4zwRtXimWhIt1BYzy9xH8YUg5iRVrDvkKa3MMRDH7+4B
	dGFaMjvOTSeDHoJIoBBMC8kGo95++RQFcqKVfUBG5dk0OI8eejjchMX0D3b5JrPqVejJ/Tok/x9
	m9C7k0JXynilqrWPz+xRJnxBHCzJGM3wrurQpJUNJgkfK1IxTSkbgRH5HBGuiXfCz5aso5AIo/5
	q+JzD9r5A//5NO9vlQECOiESypqfF/hfOScP8Zvvq3av8jVS61Ey6KtO6AKSvBTSss2nmXA09Pm
	3FSOh7k7akbAxZZN2jBlX3/XMv8fU9Mgp4tiBgSeHNrlFHWijVtrWLXz1i8Z8N/YYqIqpAuZj1i
	q7fqtHjY44FDL4nOLTQEhoWgs2Gq10k4XqRM4FItye2lo6zTavpyx7KC6rvkEFLqC1FMBLt0pmE
	dcXdKSJy6t+ePuRAu5mHf1Wt+L10thiN9SpZMsSqHuM8T71MKp3G3W9uPw0C96VgrHicHNW10AP
	14qd/Q==
X-Received: by 2002:a05:6214:8616:b0:921:1ac1:34e4 with SMTP id 6a1803df08f44-92134aefa1amr694628096d6.27.1796132053820;
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349f8c34sm325769616d6.32.2026.12.01.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNzo-00000000ogh-3PxO;
	Tue, 01 Dec 2026 09:34:12 -0400
Date: Tue, 1 Dec 2026 09:34:12 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev, Dan Williams <djbw@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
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
	driver-core@lists.linux.dev, linux-pci@vger.kernel.org,
	kvm@vger.kernel.org, patches@lists.linux.dev
Subject: Re: [PATCH v1 02/10] coco: tsm: Register the TSM class before device
 drivers
Message-ID: <20261201133412.GF1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-3-aneesh.kumar@kernel.org>
 <20261123152903.GG179082@ziepe.ca>
 <9f92f7ed-5198-45aa-9cef-515ccbf98398@amd.com>
 <20261124170754.GB114530@ziepe.ca>
 <17ee3598-9cc3-45d8-b068-31fafa06268a@amd.com>
 <20261125141722.GB246011@ziepe.ca>
 <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>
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
In-Reply-To: <976a20b1-9e40-4cff-ba70-5c58c98a340d@amd.com>

On Tue, Dec 01, 2026 at 12:45:37PM +1100, Alexey Kardashevskiy wrote:

> PCI_TSM is built in (drivers/pci/tsm.c) and is using the
> drivers/virt/coco/tsm-core.c's exports (in C terms, these are not
> even EXPORT_SYMBOL_GPL) - tsm_get, tsm_trylock_registration.

Yuk. I think this will need a look too :(

Jason
