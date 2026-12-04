Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407487;
	b=LjmvtCj+tkd2/1m8eqTKscYQTvCkEt1FrxQ1FS9q59sCpjjaeGb54jRDqwkFAbVKihUa
	 eycSLpSU7vSjaQ/PQh+kp8uXgVlOReXVZp0z4V/XZU8BicAzPzJB4xZ4uruSPTExc/s64
	 lEaqxAE7+YR+Volasn3vZZO+IyIR9N5UVha7jCdwhbh2PnJHHMPl2Vfl6V7w/2Y31Hsgs
	 U0aU87wWHiwXIgQvU9sJB94T4/6si6ijD13E2i//wAXN2FlAV2+/W2e6YqyJ4vPtpGtdy
	 XlyIeAV6JhLh9NVEJG8qwlZAD/gO+scjw6iPEpaCrfoLznZb8BX3hsDlVMmX8EbAYPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
	b=jXJTAW8iYIIFjA436EMnRfoEXHnRecQJg4YV7IkshPmIutWaTzxQNg7nejnEMFyNtfsg
	 6HbSlqimSbFQCqgl2H8PYvnrLK+xonU5B9TGc/pYdr6RAeIkuYwMuTfPW9lQe5FIzU2oX
	 0iW6yTXoWEPSi7nD2g0vprs/s5dg73AltnGRsTr2dlUYQl/H14e+DxDMcNr8lIco/nZZ8
	 L/csU6GnNjAqObHnpJSDdj04q499XCUpYoLDgE2uiSGmXlokyU0/dVQkVAs3khqKMgfGm
	 wHNCHCQojJidKNpwjsfNzh8TfZdBGOhInETjbTgyoEPfUSZQFxjaxWxp4AQCDsl1wMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw78pZJ2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8011606A33C
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 18:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8011606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=nw78pZJ2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2802933eec.0
        for <patches@lists.linux.dev>; Fri, 04 Dec 2026 10:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796407486; x=1797012286; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
        b=nw78pZJ2f3JfCz3BYp24MBQ920rOZVuz/fMfCF84U7MXitVOX7Mt5g+4Tb+u86XMcV
         nDkfyXAE4k2euE++ZdbFjvRzHxAh8FDo1Pqyi6l9OkSWJd2PZROnIpQ1wng6F2PjlKmg
         85Y2+5fovTYXe2bhCJvPwNlKJYHY3qYeQTAlV0NL3dJsUof/Ak25xTQf0b94uIXq2KrV
         HCbCKl7neX/Bzk42FTcikfRjAKLUFf703GF887LtVdzizYy240FLy3vA19bllGKj7eVd
         xw/5FryX0hxezSvCVVK6Yh3ZASCYGOp2nyywKOvN9TdiRFgaxIaJ1/3CHheIEOwB183o
         gfgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407486; x=1797012286;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/V9le4ZMpUs33hM+HH9I61H2u34y7LjAEY0w0tWEomo=;
        b=jN5IqBsOIbTZoTo2QmkblQZNe2R58HEgP0JFjxe7hVR0zZ63mdtajIs8v5cD4koMdF
         zRZioTWwQjlhXk3zW5sLhZCMs+Eld0CRlk94X3Naa9k6sB3vZ0h/ej2LfDomW+W6qTbV
         nZCIcEzcjWLZBILz4dXmOk0wHKzuu3ShRSum8awFAhJk70p56iSWqW/9rRP5mEl1W7l3
         1mEV1qrUdEd0kcKETuJ8kaaDdOOgeFG0C8+UipQsj//grDFYHJ5faKhOKilugTneTDG+
         9kxKQR0komUMxDPXyIxAhByDx3CveiQtvyg+9apUFbAbjlxdlUvTsYLW0KwIXCUEDeqi
         LMSQ==
X-Forwarded-Encrypted: i=1; AL+hErFNJKNpSqSw9gAWFe6ScSIP3In67l9GhnVr8VI1LLa8CKxBFWyIzfIUnoavnw+wf0pQPmzeOrsZ@lists.linux.dev
X-Gm-Message-State: AB4q+uFdyx6GTCpFrkIppxm7GabxddA+DzYAG85R3k/RyQ5fie5Wbekn
	ycSNlyvdmvPWJWu41PckFPXeGXDM910FGH9JJ5qi0TKG0y7K/dqa/a5MQR4d/3glS3wV0/smj4r
	T1NYT
X-Gm-Gg: AZFdTZdWmR8LmtQ8G9g3n1we4eZxKfkf1FBpMvlZXRxx3sEuk8hWKlE3b0aFiHShlro
	oYj5Z04QQWG8A9HKSj2PTrxRiz5D6s78gQNJ0vMbdWxYOpdZQ+8wHAIuZLljCCYw8FtYh2ZE4E0
	6XLpvifVPnM9bMkLS6q1QQDS+MoYUFaWtAGKaQNRqoTlvFMY9l+V7GxBgJy+569zzDMBIhnHsKb
	NBLuBpwQEa0VkQmq0fyVv0834G1B7WSukXAPhpJZuLvXBCS+XToLfFOdInJHvaxNZs/+yqMoncT
	rDbabWnzBq2Vq4+GhQSeehRCfXHQxgFDCqZY2wMwYEaJagAn0vaCmsyieL8IpVvJVSWxvxFytfq
	0Syu9RO6e9EdjhOnMMY7TvQaYvLNh9UmJtGyMrs8QifsGUF1yZV68JyLNQqhmPCxn/2vdpNVpmg
	36ANHWX1ubidgUEkCaHNtnLyQNOQU6D0kkIzkbTFuqho5dpRf8nDRQnrrwtDNDHPWKsk4fAkr91
	EmiS7Kw1uba9KSL8gTAdtm+MXuP3ZRF9RPLQVt1p30Zh01eLP2U07yIkN2cAVdMOOAMcyLV5PBg
	S/xQAfqifGCWfxcBbAMFyE4=
X-Received: by 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr2750584eec.5.1796407485857;
        Fri, 04 Dec 2026 10:04:45 -0800 (PST)
Received: from ziepe.ca ([130.41.10.206])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm9915508eec.12.2026.12.04.10.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:04:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZXeG-00000009rG9-0dgf;
	Fri, 04 Dec 2026 14:04:44 -0400
Date: Fri, 4 Dec 2026 14:04:44 -0400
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
Message-ID: <20261204180444.GK1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
In-Reply-To: <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>

On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:

> I didn't follow the attestation part closely, so may need more background
> to better understand the open here. I vaguely remember you gave an idea
> about returning a ctlv fd in vdev creation, but not sure whether you already
> covered all your thoughts there.

Yeah, that's a bit separate

But you can imagine the system as a tunnel,
 1) The host gets an attestation FD it reports SPDM information and
    the host accepts it
 2) The VMM gets an attestation FD and it gives the same SPDM
    information and maybe a bit more, scoped to the VDEVICE, not the
    physical device. So collection actions on this FD (only) cause
    guest visible changes.
 3) The guest guest an attestaion FD, and it shows the same
    information as #1, in the same way

The attestation FD is reflecting standards based stuff, so it turns
out all the vendors have or can align to it, in all three
presentations.

Then there are four attestation ops:
              Physical                  Guest
 prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
 start        KEY_EXCHANGE .. FINISH    no change
 get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
     	      				TDISP INTERFACE_REPORT
 accept       Load IDE Keys             TDISP RUN

and the device trust sequence:
 trust=full
 bind         pIOMMU to DMA             DMA_ENABLE
                                        vIOMMU to DMA

From a user flow on the attestation FD the same code works on guest
and host just as well.

The goal of the secure world is to provide the fullest API surface and
make it 1:1 between guest and host.

I don't know how the VMM will relay the TDISP locked/run ops right
now, but the guest/host side seems to be working out.

> 'lock/unlock' sounds directly related to attestation, but I'm not sure
> about 'run'. Is 'run' state triggering any specific action from attestation angle?

For SPDM, to be general, we have this notion of 'accept' which means
the userspace has looked at the connection and device then approved
it.

Upon approval the kernel does 'something' defined by the driver
that created the SPDM attestation interface. So it is fine for Guest
TSM to define its accept action as RUN

This is also convient because the session binding from LOCKED -> RUN,
that proves nothing unlocked it, is contained entirely with a single
FD under a single cookie, which seems much more robust than what we
had with sysfs..

Jason
