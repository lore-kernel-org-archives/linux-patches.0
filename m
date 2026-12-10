Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908872;
	b=Byg/gh4uL8voGDvsNcg/4RsPuXkNjm+LTFr0OjywCqXX3Dszm3myjT85VNoyJLRD+SM4
	 HafYWxGSO4dNAeqxYtuMTnFg7sKrxI0cHtZ/z8vIoF5Pckw/8ebvXJwpaEp14NMamPLF1
	 89VRvMGE2XtBg71DGUR+0KP1u2L/5FsRjbGWomoHB6+SGK85hqGQLQsjuX2EI+3BA3Uqc
	 auLg4Sf+xWDuevE64vRsCrKiZvZuR3KDpdfo4IutVw4YBuXHJ/xEhfLnmj1IfMbUrdLNe
	 CAm3z7IQrZr1FxQRzzkbXjSWRIJ1eWAYpmwKgKZQPVgXIwcsGxqaH6OMYXoZeF8h03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
	b=02hJwl4aLqT40Wxs+gDJRpxVA6lX5t32mnvvTTGX+3gXmELVzaseV1yXim8C4iNYvW/h
	 JGnsy8OcckRG7q7VyRvhHVTZKCBMKFUNWIXQZ+ucJ0L1NFlXH3eFssdGB2VgE9L90T6gW
	 2VGZPMMeO4bu5hlkvk/9FxrK3uYRj5x6lImzyWbte5LhqAuBEo/0YoRx6ogVI7XJXqyNP
	 IDIYJ4xKOQeRejYWKDNbiVZMo6Xhnhbk35mRluVBwgbhf0j8eStj9ZhY98xMctTQLuHIO
	 hvsSmPNKrvgO6rBx8pEwhdqmIQEtG8Znqqlm7xk4HstgPzczXSTn4lnIFCOwrNK0gDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="LdMVXr/F";
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965C5606A325
	for <patches@lists.linux.dev>; Thu, 10 Dec 2026 13:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965C5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=LdMVXr/F
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921e49d62d4so13761776d6.0
        for <patches@lists.linux.dev>; Thu, 10 Dec 2026 05:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796908870; x=1797513670; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=LdMVXr/FECMt6YpGc6WilD68sQoP4sY0z5IVakZ/952OM9QVJ32+jda46s5l13J1rf
         ei+ZdGXObaz/CFXLyWt7iANCCdXC4tcKh08QAwwNts42J8XE660MVQ6/7b1SoQyOKRX6
         ABRaRW5vryMtV+c0t/wDmIFDKQ10BTQwZp/wmmHQZLvt7QQr60qY88afshvQutkoGg0T
         xH+qVMYvUHbuJqS5oVh5mASro2VZBXLLr3/isBurU0ZM0mB+VjURFD25fxzAzWAGaVqE
         nDVKP5qQKmz/Qpd7ZWwOVUAPqm7uKYUvokbfVCb5WYwF4ea3X3U4E1ulR3P2VvAwKSaY
         /tSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908870; x=1797513670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DOMOahYSaqQS2cE1qpbCAEvI1FnM4uxoIUnzv5qsZ+w=;
        b=KQET6L+BpiWlXLDK3wkCilCPeMJhsjbzrz65HC0IbNEHkzyhX0qg0JAst3mDjgI4hZ
         0TOVrKL8zZPmp/VQqcSLylg5TO+/bFXjZP+YSLPAsrI2+78sU2tX+z3U4wiwgzjyg8ud
         1KmEMrMxMFHBhaL27T2mukIVl7kySMULDX3/xgU/hKPj1tuRjj1UJeIAZXKythUGR6KP
         qbBGueJm9atdYYvz33sR+Rug93yuWfpTHedhyb+AmOCu30yRyv/vXJJIOG9DZL6HlGCk
         F+PUWiGTJlpijcCYpkde6TIr9mI9GknJ0R070hHWtnQoeACp1jvrzbKNzm4eOsfuR4OU
         FnBw==
X-Forwarded-Encrypted: i=1; AL+hErGtx8kTk+CnZ8jSwDwMHiiaMD4n76TQX7lkOJAt+UpO5Fc59OjICZXf22uK4cwmeCCZDytC7BQP@lists.linux.dev
X-Gm-Message-State: AB4q+uH1U4mfZs+lbNz+vovsFJ3bwdXKCm2aq3p1Ev0gBl9V1+UZjqgQ
	uUXvidWKTRTSwuqVBsyrLHq6t9t+CaWB6E6y2MGy1iLAowgMR5TJwDiUkx5b12/zGYY=
X-Gm-Gg: AZFdTZfqWhf6b9BAlTv5zk6JnPnWigU0BQ0Ug+i24u0SKcKG0tMvE+VR6N2r5N0D7pz
	qiNvvn9hM0UcCPUyiIWh46ByLBxy46/XEgZ8KBpvLeNwFEHJNsXzgXhaLPeTp7k7NQY9xv54Ycu
	NhQB9CW1HEDEvcEFUHCfM5i7NfXIXS2bu02dJiauPh9nntonLV9OnMjdYRz3cXvkaPHJUIjpWd7
	4mhPbF3wKTsSuac740oUn56YJwK0tSwLVjUx4euJACaCCUUQtH4Bapxrp7APf8zF+u4F7A1S3IB
	Gy1R0c5/A/U/2XTFnsx5x2wa7dMqoWOX/fNjnTEI+UNU8YW9Ifa2IJRRxPMAC1VcsH/0iC7q2fA
	MyAoyMRS/CULXB69ta/X535AVz/W2VCoRTN2bP4AaEx1rldzF8xjKuI36AR/dsp3mP7paShhwcC
	6B6qfkotfjGVWJZMZFD0hkMqs3oqJFLf0r0KlpGbjW6dOawsWAC7IFJ4Hj2AMsCZ/ECCR532rMc
	egX4SJC4P/1Qndar9NzKs9LxpPTXLhT73HcLm9C00FBqPyeBmw26s1MWMiKqTlu9b0rPtGZAxt4
	nYCKX0H2gtN1xG+D2x3IzSJr14P1jOmGAPQOb9jjaXRAHgdT9WlKH2XHU65MO14mAtvxlSLDyFs
	XmffpFB18iw==
X-Received: by 2002:a05:6214:29ee:b0:921:5fda:931c with SMTP id 6a1803df08f44-923c36f6be2mr93987966d6.33.1796908870308;
        Thu, 10 Dec 2026 05:21:10 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c316d295sm41805466d6.28.2026.12.10.05.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:21:09 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbe57-00000009xii-01y7;
	Thu, 10 Dec 2026 09:21:09 -0400
Date: Thu, 10 Dec 2026 09:21:08 -0400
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
Message-ID: <20261210132108.GB1855835@ziepe.ca>
References: <20261207135024.GN1074888@ziepe.ca>
 <IA0PR11MB8302F3D11CD443B517AD8A4EE7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208134037.GW1074888@ziepe.ca>
 <IA0PR11MB8302692E1DBE7F9A92462622E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208141330.GX1074888@ziepe.ca>
 <IA0PR11MB83027C97E2AC18BCE0201BD1E7562@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261208154010.GY1074888@ziepe.ca>
 <IA0PR11MB83029DC1FE5F3035779FFB83E7552@IA0PR11MB8302.namprd11.prod.outlook.com>
 <20261209131840.GC1074888@ziepe.ca>
 <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA0PR11MB8302B25FD73F82E74E7971C4E7542@IA0PR11MB8302.namprd11.prod.outlook.com>

On Thu, Dec 10, 2026 at 12:49:26PM +0000, Reshetova, Elena wrote:
> Next, when host invokes TDX module to do measurement fetch
> on behalf of guest (and passes the guest nonce also), TDX Module
> based on earlier recorded information can determine who asked
> for this measurement request (given that nonce should be random
> and bit enough collisions are improbable) and would know that
> this this guest above and update digest respectively 
> once it gets measurements.  Having host indicating his own measurement
> with some input bit helps here also just to save time for TDX
> module search, but it is no longer required. 

Please don't rely on comparing nonces, nothing should rely on matching
random numbers when we have definitive knowledge available. Just use a
bit.

I still don't think there is value in this complexity. The hypervisor
can still trigger async collections since it sees the plaintext nonce
and that is the main issue..

> Yes, digest storage per function is what I meant when saying we need
> to store digest per TDI. Our minimal unit of the control is TDI
> in FW, so this will have its TDSIP report digest and its measurement digest. 
> The fact that all measurement requests are handled in practice
> by device PF is separate, but guest requests measurements in the
> context of a TDI, not PF/physical device (which it doesn’t even see). 

It is normal to assign a PF to a guest. Make sure you support it :)

> > It is OK, but again see above about "tsm provided nonce". If you
> > expect a collection to happen before the vdevice is created then you
> > can't store it on the vdevice.
> 
> Yes, but this collection will be done only by the host right, not guest? 
> For host collections we will store it on our analogy of the pdevice. 

With TSM provided nonce, I think the idea is the host triggers a
collection, the TSM stores the digests, a vdevice is created, VM
started, guest observes the digests from the original host collection.

IDK for sure.

Jason
