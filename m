Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821228;
	b=vQIHMZpaAfGKzRdXh8AllBOs2SDnvceGz8SWTuSV8thoUuXn5f6Icf3nT6DKGPS8nFz0
	 kkvxCqlJIUH3GR7BRD9kUEXffJ2VoDvvTGi0XV7hgTL9LeGNHPnOI6WUGklIzWoz+JGZr
	 WYSU0/tY3ZIamOeHhD8vPnnLLBJ7FDf4cEHzw0MkEM9XYAeEgegx2kOw2wWZXZe7EHs3C
	 UCsDbUyNc6vvuAdxrvSL0A5TKwr+CoB2v223OZGcvkcgHLu5AcXo3yM7czWJ//Sj4i+oy
	 hkKeQtKRTExhGi/799Q/tM4fBB7lPBlipVtKvq6VUV4ALcSR2/s2hzz7TpSJ+Iuc3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
	b=1f4d1PpkLudLb3Jsw+Z2FnjPeABqsxbVY76rkfEpRGCIovGZYhK0PE11r1dmc0sol1pk
	 1P0df0MLhaSUJYkvyiHRMhpMPrHAlyBpRtsjGl2m1KybQx5FooA1IqXVMVyfNc/qjhPB/
	 MIsNEbwwgjYKxyZemShqY1icj+Hek5QnowgL5gfz48WpzrHxCcFjgUDE9fDsI4hgN+MNz
	 lBbd17ffmq1PI4bVJN9ymBndktxlUEPUP2Tg++/yskHyQMFBi9PB2luhc7iq6/UbBjoZU
	 gekdGD1VoucjOZ5tEuF0OkpJAmsjfGuj8XHPfmBm3M9LorqBtKHxkfSMR3h4zyDZ61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CJuIPh5A;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2693606A339
	for <patches@lists.linux.dev>; Wed,  9 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2693606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=CJuIPh5A
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5430f70c827so7458991cf.2
        for <patches@lists.linux.dev>; Wed, 09 Dec 2026 05:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796821226; x=1797426026; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=CJuIPh5AcYOGEKbFDFfEyer9WyrkPTLtBSbyKcwPAxNwuIhabAW7ycKh4xG8b4yeqF
         fxR8quzI7s7qfDtJ1s1zX+v4OYE09suwYLxbswofA8FXa0jxFhmtkMhayKWNXMmgXHmb
         CYXKxyrK1dVQ050WVD+W5GHb7EYWjGSqmW3rTv44qDtxCsXQDjHEnOf/S3ugNhlmtzk2
         v2Z6tF6aaAxuKozHNhJk8OxtvSL9tOJOj6HaYeuiLrtLVIOmNFGtGIDGvfV9UJq9DeAX
         FEPui8agoioIj+s1YnyweQLTJDYhLcRfUVSzbH0EDYccDlDVQqNx5YHk58XkrUFyQKjT
         L8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821226; x=1797426026;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tp2RjHFncoxeaBPV8pA4QHHRMRYK8kT5VB3/advIrb4=;
        b=Do5w7ua5Ih10jTyDwKXZce63Cc5O9b1DPN+pVmjVoGZVKj/8nB5nNSXKveLBoAK1P9
         vYF17vvLGqjb1ipfi5QefXwH6YffxeaaYr0LLPg1gNFXcN7a0nxiO8IsFIaVyUVXGHl1
         jID0lk/JRDwp8kwfzYyu5tgcGL31vScdCFsrcMNseQTvXOLWKjFcK3fP6d48P0POLHS/
         x5HYcSUpYSEOnm4xW7Tz7uBKIoYIz9+fjvktXQE0bFP4OYvcgJLg11NXMnmfYC9vMyZ+
         4zkmpy3CY8gEm7oDmL6XOE2J3dm6cvG1K/Rklsix6buw8ciz0p1ymz3OEAoBUjTfNvvf
         oiaQ==
X-Forwarded-Encrypted: i=1; AL+hErEtPz+QJJPWFZqtsmG4L4wXhS6pIyvvLnB45KPBIpASjsPS1IPua2+oPcJAj3AA8SMmAF6vFNzT@lists.linux.dev
X-Gm-Message-State: AB4q+uHX5iVauQuSVlQRgRmDbjiu/uCWzKzzsdNHQIF1DEZur1RMeUMW
	aQjBts+9SzXire8KjGU32g3k6LfiLaJlvdCCPrQL/Oe7XX7RgAag3Ex565Vei9jYJH4=
X-Gm-Gg: AZFdTZcnh6nMAn+kklkp6CuLffTQqynsG1YlwtfxR/6zBYa/mA45j9vcUf7SiZ7snTN
	Jr/4KkpAcyOBEn6VV48Fq2aBztiRf9V6ccRJEwi5lhAB42rD2yEHmVC6B3fcR/zOIJBHBBRMxJB
	8eVy4ObAOi7GcT5J2mRHKsi0vlHhJ3InygwGX9IbhrCe95zSe5Al6MamAJ3G4cMvCV04SAc3/gH
	SiX1XHZWDYn4HENHUh1thgn18i5tzetY0Hu9SVE5xk8n5hZPexAB/1NbnjZ687e2qu12ErrcnIN
	VzgGZBobT/iZyMn5+RhHud4+tXGv2jYxhiUv/Wj7Ruak6X81qupCF/QX1/s6pIwCNiQI96Kz5Bx
	MJHcfYBcCTC2P5+3GnZBiPxl8kHOyMdT5Q32YHD3rMbU52uusDwco7X+P0RJfZJM5BXZ+kMgUSV
	4Z+BYGOpa2NfirZM4q2yvWww/U0XGTY4H4S6cs9De/x26ykzEB9w0v21ylPe8J9JYYI5+SDzNcs
	9vdnGzNQ028A3y7mZGg0cAQLqvDy3fGPI+gEaYhf0YaUfvT+rUBBxAaLJ3KrF1d0fr0nDJAsFyl
	Dba8OEng9REZ0P4kmkF7KZKfLc97LU7ADhRohKQK6c9vF11D5dqBaeB4ywveoNsihnwb1Q==
X-Received: by 2002:a05:622a:1f0e:b0:55d:36a7:81c2 with SMTP id d75a77b69052e-55e7d8cac11mr41223371cf.5.1796821226447;
        Wed, 09 Dec 2026 05:00:26 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c469b40sm20824201cf.18.2026.12.09.05.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:00:25 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbHHV-00000006qeA-0A7J;
	Wed, 09 Dec 2026 09:00:25 -0400
Date: Wed, 9 Dec 2026 09:00:25 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: "Reshetova, Elena" <elena.reshetova@intel.com>,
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
Message-ID: <20261209130025.GB1074888@ziepe.ca>
References: <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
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
In-Reply-To: <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>

On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > It is not multiple devices, nor is it locking "in flight" it is you
> > cannot disturb the VM's context from the host.
> > 
> > The host cannot fetch measurements while a VM is running if that fetch
> > will cause the VM state to be mutated. Very simple statement.
> 
> I get the statement. And the state is "digests". What I miss is how
> the host can mutate the state to corrupt the guest. I am missing
> some assumptions here or I badly misunderstand the specs.

Guest triggers a collection
Host triggers a collection
Guest read digests

Guest finds digest == host collection, fails. Guest is now corrupted
and may panic because it looks like the hypervisor is attacking it.

> The guest's TIO_MSG_TDI_INFO goes via the host anyway, the host sees
> the guest's nonce. The host sees the nonce from the guest and
> figures out that it is not the nonce which it used for the last
> measurements fetch (for another guest or for itself) from the PF via
> the PSP. So the host fetches the measurements again, with the guest
> nonce, this operation updates the digests in the PSP and the
> TIO_MSG_TDI_INFO response.

No way, the device is free to change its measurements on every fetch,
you can't guarentee the digests will match like this.

You must block host measurements once the guest can view the digests,
or provide an API for the host to do a collection without updating the
digests.

Jason
