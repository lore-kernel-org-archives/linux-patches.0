Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736855;
	b=oNau1W0nyayusrqXwDKeUEiWTwzHc26KYQHdzc+TCqnaMg6fplegj+Z2e54g2wjqVMdS
	 BnlKCfwrv2FYF1fwW6Yg8EkiWqnfCuZzvKEuFFTkdPLJMUgUYtNoxCuyOU+khFNH3qM1x
	 UTnCVWCO/bCWeMeu9OiG7YkhTTneogBBdHLSRnD1SHF71B6jS9jkWecTij3iXlQo9+gnE
	 TxU+gj83vraSVOsLVsvW7Dd4WEAnsiqO3/qR3VN2oonqdZPV8KNy+mEsvegOVketLxJyQ
	 MHjhUmQgUa5fCcm/SjX8sooFD32c1zD8IZH+RT+jwNBSp6msnk6qXkBg8OoWzOBlFAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
	b=J6tyQi9zFANJuen0s5DEp8Bup1ARiymiO2Uw41Bordr0vJ06qaWT4AEZdhZuH472jOZA
	 pCelpaog+JpwBcgM/+cX8nlrIY1tQHe+DgW//L8vT2Fzr2cW7ytkWN9aTQWuiPvYBoKxK
	 C6/eHZducyuidz2TjK9HtbI8q1doY0mVgSejdZWTYvesqOcicm1Q7fbkkeUDYiosDL7kx
	 OGoJB7gvDYIVvI7EIMFh/2dicEwsNCSoAVnscM4j28RLCi/oI4UJWVyahjkA2vj454Zte
	 kqiDb6oGqgTc7HY/2gOlSgr+A/NDPfDCKB/m0pkl7pdnIOfX8c5qpZGNaJge7cbCrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AF0606A333
	for <patches@lists.linux.dev>; Tue,  8 Dec 2026 13:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AF0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=pAMbhpfY
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961b68685so402399085a.3
        for <patches@lists.linux.dev>; Tue, 08 Dec 2026 05:34:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796736854; x=1797341654; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=pAMbhpfYmOfRPp6Kz8Ru8DggM5BFuaxK92FJy5QPan4YrigT9F/kqTijGbL2zOQ1L8
         jczLPq9CaDuBjR95dFOZ+ZMgrJY/MBgFcGtBjNeWgTrHEW1J7IHvbhVfkovtRcb68FbQ
         s1oFRFB9CAC1C25mp8Ee9s7nuq6Pv9L2GVfNbCiDVQShVo9IvcSDDr0Pw7z1j5Y5hQcM
         YwD4HfE3oNqjzJQvYyz9anbjD9Mi9d1hIVDgBsXRPCnSSHsIGtAjuXg9aOIgrG6ZeHcL
         O8ayfzyDBrc+SFrwt8sAsi6+QM9jAW9khXxQybWuhVWIgJxXlTUChPtayZ4OVb2y3u9y
         55sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736854; x=1797341654;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzPfgDW2oKCvxadz9uFRis1RI/cO6k8gnUJekmOLFJI=;
        b=Nb95RZLYgubj5haHzetpjCoIN9dyfNQ6NDJDlZrgiZSXqVCzgY1oSsIIkxb4BUCtQ6
         cO3tAWtczWkwQTvbqonLi9eoM+vMxC0aKY3ROsrbsswxIP4Z1chQYjVC1868J6rMrNMZ
         fP8RFIzECiz2RBuP81zLDsc055F+caTsan322gUO5FFWWlxKpqmvaO5ZjyKWhMS3dYJ7
         7TbyR1nOwWcsXgKaSGjPKOB36rb4WAJVlIqovCg6qddTYcMcIM67Niej+AQyLuIoEgzx
         yTBQ31btvUh5cl+Syotqo7kFier/ShYisOJ9KIcr30BCvLL3+sqh+VMPHA22x5yBFpLI
         magw==
X-Forwarded-Encrypted: i=1; AL+hErHR5iOyNSU/jFp0OmLZAuEC4/KW2oLhAaiasp56oVC7EdDl9DASWBUM6oG7XV7+EWXWbKgDJOyg@lists.linux.dev
X-Gm-Message-State: APuU4Z9GUKyr91WNOwt1Mh044XN9MtmaHmCOkwk2AvQmjd0Z9YCv2nNz
	biPkOs+ViWMudTyOfUY32IW5cs7CsaKifsdfyuC6rLAEM69aonj8l49Jeg2c75oSxZA=
X-Gm-Gg: AZFdTZd3ayP/jD8qwH4AihJOge6L+lkCdjxrX4sQXvwp0xtuJYGDh2uOBdqsbhogIrP
	oRlVuUyHLoQ3c/ENh1p7BZN21WWzMNTSEwqm+rTRrHjDKozEc7pDNbDtt5BmxDlO3l0Z0vgE5k0
	GKMklGCGKJY5ainiXxxE5i+21MAzeXEK0fZFyhhVoLa1EYvV1uvo6tzEKh0R/+HBMNj1KqE37hL
	f9teCZa1NmzQ2FuG1H9nt8FjTAJdaDXOqklSjmFO5pL4+z//4yRV2y3TqsLQkqfWj73GYsxH4gc
	JuZr9HXWSzOlZFsGz3m91H2m4QMkRXKwX9+tGLHxmbxUDouBaXpTksLKAqSNNYSIO0nHGTT4TVo
	EMoZCZe4HQWt0Ciunb3fvebjSqUq8T1y8j9ubv3XjqTNm/FneBuWkZ6cr8i7FdIwQCdRuhFVkmi
	2AT5moFBAc4yzog2ZrZSzOb3+qGGdLtiFOpLk6Cq7l52gZU2k64ul/Q7nwQZK6mtXIq/g/slkW6
	T8atUEfQQqLGLoZyWmR4PVUb1jmPNvDZIibqStcvD2DUt+tzvHnHxNixaJkFdLiGhVsMhxasZlf
	QhJklyRwQPvcTWFKLvWfSrEqJrbvilp5XgE8zrdv0lrjY+QA5FkP9vIgDwGdLWfIVAJ9SRFfLir
	r9eCg8RLg
X-Received: by 2002:a05:620a:f06:b0:94a:96e:82c with SMTP id af79cd13be357-94a8267ffe7mr2137886385a.6.1796736853656;
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1181685585a.39.2026.12.08.05.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:34:13 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xavKe-00000003Pjp-2KVy;
	Tue, 08 Dec 2026 09:34:12 -0400
Date: Tue, 8 Dec 2026 09:34:12 -0400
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
Message-ID: <20261208133412.GV1074888@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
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
In-Reply-To: <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>

On Tue, Dec 08, 2026 at 01:52:02PM +1100, Alexey Kardashevskiy wrote:
> > AMD has two messages to transfer the information.
> > 
> > The decrypted 'guest to host' operation to read the interface report
> > bytes itself.
> 
> Right. Which the host handles by asking the psp for the blob.
> 
> > The encrypted TIO_MSG_TDI_INFO which carries CERTS_DIGEST,
> > MEAS_DIGEST, INTERFACE_REPORT_DIGEST
> > 
> > You cannot allow any host operation under /dev/attestationX to modify
> > the three digests in TIO_MSG_TDI_INFO. It is the exact same issue TDX
> > has.>
> > Given the guest can legally issue TIO_MSG_TDI_INFO at any time, there
> > is no locking way to fix this.
> 
> It is multiple guests talking to the PSP with their own measurements
> nonces => multiple vdevices => the HV will have to do some
> locking. And if it does so, then it can lock itself out of
> get_measurements if a guest request is in flight.

It is not multiple devices, nor is it locking "in flight" it is you
cannot disturb the VM's context from the host.

The host cannot fetch measurements while a VM is running if that fetch
will cause the VM state to be mutated. Very simple statement.

Jason
