Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998697;
	b=jfJAtyMQG6NL3a8akVOzJTclcwFgiloyf1aHVcFSujcvN4DbaeIozw8s5cE/B1MrZULg
	 U2cXomLJhbWoKUh1iYoEwIR2s2UKISrDBvYgfl6KtFCp+tzdePv5BjuUD8WtM+7TBpm55
	 +LDN68Hsu2QbeAAvknHxO+hnxgzwljtYKakt1ccNJKL+fb4GcLs3mgZBLE8/HSpr6K6MT
	 C+22njxH2hmJvpE46HN6596yOlE03mCG0fExkQjrLQz29GuPil+BKrV+iEVom9Qs1xKiW
	 AsKSSTs2rLIlEiWztNdr8VV8FxGGYlLxpsr90ka5cooXJ7awZoju/wu1tuvFrQvJozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
	b=edglKYN8/tULelr1gquqNjsXwbRFMu07UNo0cscb6fbU5wB3A8sGOSrOc8ecSmk5Fosx
	 TEzKMCEuq2p9m0HNX4eGLUbnsiVHuAtvA+FprvSaWcXK2XgpVS8UlHL7tb5TWSYUmR8P9
	 70sIPcQrZ1T5/5YkKSpJ0VUaFDo7/7IfWWiRrkX3n5lOjmqcNAUgu4VDuKZWbGtEQbYjZ
	 MMF42vsyEbMt8IDPVSJ8tJWTRhd9eqOGtf1BxqfjJENcyV3kIDhL4O9ZNW8Ao7LCl40Uu
	 J8XiUh/3X4lVrSDI9XtsmxmW2Yoa+VPa3tpivnSPj7fVlACgmHCvIr5ccU/mu0ZAUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BEB606A32E
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 14:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BEB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GnQqMmzE
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949dcf80821so97670185a.0
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 06:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998696; x=1797603496; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=GnQqMmzE/w3aV/bU8Uk/z0zZWZtlkbNEzd8qvC8Y92jLaTS15kw9e+jWC1s/k/PCkJ
         ClPbzF//eVKywgfICFNNdSNLTXABFahGYK906n34yJNY3dw+rE79B7BKksfIgcXZV2Ve
         1Q39e/v6NWfBhy0LHSva6aeDVjSl2ucGvqQ+LG/aqZUmYRkJhEB0YjlwLoyhl3Olml7p
         a393hXjqZuqdKcdYijZW7bpyHZKRN41DwUYEQljpYhevTUBrtwcEpVgOmSXJQC8u6hJ3
         viIoRmhFLMEEf4EfAbhvkPpI+jNLs8BNsBKaFMUbTrT9/0DWwS/Q5JjnspcIVzuF8h3F
         +iDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998696; x=1797603496;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jCihCRAZx8OVtxXlmHcJp9rhcVcvi+fNAaDi0dXCfW0=;
        b=Y/lnwTSQjLNlq1ya+1KvtcU2zTAZnNuqcLzN/EJ7FiGINvUsXmyAVv5IlipPsE/3Rm
         N0WVBXnL4oF2t/5FJEyUQBnpvAc65n4OTx6q95vEwCNmj4qVGsn8mhFu1KKjA8n+A0O4
         xXJcFRqiPsAGycblZjlcO7Q3pLzfob99nSDtpylR1RASXTIQxEGvOxIe4FfshMtShn/h
         R4aCNMMLjkmSwhulZJPf8zEcZcPi9Q0sRPsOYN1p5qMuhlk4+/49uEWjpCTuF4MH4DDv
         bKfbm/mfTMMd1IZMWV6zDGtqvTgNx1lKOVLcUwcKcrbNPLEkUrbGc8HAAeNC98zD/eEl
         dRzg==
X-Forwarded-Encrypted: i=1; AL+hErGRlEx3CGDx2UCiAVIpPufcIrk64WjY7WBmItq47ySVun3uEp4Zr1orxr9S8nH9uNuTwVZI45ZT@lists.linux.dev
X-Gm-Message-State: APuU4Z+4T4B1QuM6NPBBk+ezP5OiUy+IOgOy2cmy0pYldXrMzNdMFYDj
	nyZt0MQwyMcCpx4g5XVoIvQYRjfJkFMJ7zG+KCpRfd+ZQXDUHZAe1zGf22S8pGSn7AY=
X-Gm-Gg: AZFdTZeUxAwkx0F3SnJat8F1DVkBmMi3OxbDzzGiAV0ixaChB9o4EDVVCIrdxizr1Oq
	ECvWSYVzrWFZcsIynUoGGZwS0ZSP5JaSYbglK3oAEhybRATEFANb2Xtvcrz/c5Lq2YCAFeWWYIy
	LwHe22p7W+w/eCDZMlaTRjE+yHGMIebwxVI1lb6McYBRPxkkkcnj4VW/lLYN79KRpAb6SEHBoMT
	7ZR8XtqdT5SM/KjgasmyEyN3LE6HbjfttmzhtZzpiLcOaZnShPZ3cjIgqEpXz0dNrqu5+CbGoum
	NOb7uw4NBMs4UIBdFXYXUtmV+VCqer7Hl8Jhk4mmEesCCd90baRghxkT14Q/rnBSCfzGzddNHh/
	cYHnlK+V2HCMl0wAx+S4l4qpJqlYqfBMqGlB4lpJ5QYIdNjYEbB4YopwJFBBqxm+kU+wimqCHGx
	1GvABtS6NvCWR82lBwit6jijeNqjtDJ04B4fl1MZUU4ZFFfHu2bGvakigXUCARcGweC56/0+7km
	lAOy7qt6At8mHB6xPUw7QsNyyzLK5EWVzAntlMUQr1ZrBh2ljyWHfIVjP7/gV2pZNTs+ElHeR5R
	bTWyxj2hsdv1BEeRlnQwPZAl7v7UX/zzzEaQPel3oSYLrHpUR/vdyJdGtfgN67xAA8wpqqCSqyl
	K0VCVaQ/SV6uF/96kYzWm4SpJB32TZTk=
X-Received: by 2002:a05:620a:29c2:b0:949:8d02:38aa with SMTP id af79cd13be357-94ae6dd86b4mr387265985a.51.1796998695960;
        Fri, 11 Dec 2026 06:18:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm240284685a.8.2026.12.11.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1Rt-0000000CqfH-2t2s;
	Fri, 11 Dec 2026 10:18:13 -0400
Date: Fri, 11 Dec 2026 10:18:13 -0400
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
Message-ID: <20261211141813.GD2497031@ziepe.ca>
References: <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261210132108.GB1855835@ziepe.ca>
 <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>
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
In-Reply-To: <IA0PR11MB83028A44F209594563F49BA0E7532@IA0PR11MB8302.namprd11.prod.outlook.com>

On Fri, Dec 11, 2026 at 09:08:45AM +0000, Reshetova, Elena wrote:
> > On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> > > Next, when host invokes TDX module to do measurement fetch
> > > on behalf of guest (and passes the guest nonce also), TDX Module
> > > based on earlier recorded information can determine who asked
> > > for this measurement request (given that nonce should be random
> > > and bit enough collisions are improbable) and would know that
> > > this this guest above and update digest respectively
> > > once it gets measurements.  Having host indicating his own measurement
> > > with some input bit helps here also just to save time for TDX
> > > module search, but it is no longer required.
> > 
> > Please don't rely on comparing nonces, nothing should rely on matching
> > random numbers when we have definitive knowledge available. Just use a
> > bit.
> 
> But where is the definite knowledge?

The host knows definitively if it is collecting for itself or for a
specific vdevice. The host can always tell TDX module.

There is no integrity or confidentiality issue here, a hostile host
can only cause DOS by causing guest evidence collection to fail.

> Host bit will only indicate whenever
> this collection is for the host itself or for one of the guests. 
> Or are you saying that *in addition* to this bit, the host request for
> measurement collection should contain TDI identifier?

Yes, that's what ARM is doing. Host knows exactly what it is
collecting for.

> (you dont need the bit in this case actually, you can just provide
> NULL TDI identifier when host collects for itself which is always
> from host pov scoped to device SPDM session).

Yep
 
> I know ARM's RMI host measurement request is VDEV scoped, but

Yep

> for us this request from the host side is scoped to the device spdm
> connection (and since only one SPDM session is done per device,
> this equals to be device scope). 

This is wrong design for all the reasons we have recently discussed..

I'm not sure it can even work for all the SRIOV cases?? You can't have
one digest per PF shared between VF guests. That is completely broken.

> If I understand AMD spec correctly (Alexey please correct me), AMD
> is the same as Intel with regards to the host facing interface,
> i.e. device/connection scoped.

It sounded like it, and has the same problems.

> > With TSM provided nonce, I think the idea is the host triggers a
> > collection, the TSM stores the digests, a vdevice is created, VM
> > started, guest observes the digests from the original host collection.
> 
> Yes, in this case there is an additional requirement for the guest to
> securely access the digests from the host initial collections.

Yes, I think/suspect so.

I think probably end up storing a 'VM current' and 'freshest' digest,
and you need a specific operation to make 'VM current' match
'freshest'.

When the VM requests collection it will trigger the above
operation. This ensures the VM visible digests change in sync with the
VM's expectations and don't just randomly change while it is running.

The host decides when it issues a new physical collection request to
update 'freshest'

'freshest' would be stored on the physical device and 'vm current'
would be stored on the vdevice

> Btw, is this model smth Linux ready to support in foreseeable future?
> i.e. do we want to design the flows now with this usecase in mind in the
> way that even if we dont enable it now, the overall flows/structs/etc
> are ready for plugging it in later?

Everyone seems to be reacting to the one customer that is asking for
this weird flow, so I'd like to have some notion about how it should
work, especially on the guest if running on a hypervisor using it.

And from a guest perspecitve we can't have the digests changing
unpredictably out of sync with the host provided evidence.

Jason
