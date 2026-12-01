Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131967;
	b=eqCbnis5+Ms4XdQsOFinBohBkyH9IoQGG4z+1myKaWvr3wffGX1h2g0y8W7N+3zTrrwI
	 jhWtKJMTrRFFS+bdnQrrcOw3jC500DIDiHe8G+73RpCaozx0HgBnCkK1AbeJ2IBZy2Wa/
	 41xDKpDimBwwANYKHVC64hNZKaUV9umu3aURCWkKDZTr2Wjf3qS6pMBFLdxrK5+MTlJQv
	 Lg5Mv3hwDbHn0PR25L8whWQiXrzCAve9rUdL0iJhPTKF9cPXaKIx1hKP6LWiYPSE13DvQ
	 58l0J5BjyGanE2raawDrAxrmwExvCqhGs5S8s+a/mfk5oIwJy8TlsWXWTAwSQD3ZvEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T3wdSUtvh3b5noX4vPr7Kanz2WiFkhEv7ivn6i/6sMA=;
	b=z962DlFQBH4zWW62YTLAQCd3tPi4LccDl00G7BtPx+5rfkjGpLZjD7sqK4r+LCdnv3Bv
	 j6qKqLDbGkTKHaCibZMtNQWj4CtTlGSrWpfMmx66OoSeb9t/1nSk9IKJcFQuTUZVSjmLH
	 jmY//Km79CssfD7+zXDLrg8PSjE/vN0LzYSuKBMfcC2dY0uKWUqVws/A7v+1Z2CMfCu9a
	 EWV1vnaK1td68MZfTcT10TlMgUZ7NA3X8baR2ujMdtPKwfd502QLO3pbnoFzwRe35CYrX
	 WLA5ehy0OjaVnbbGVIw5Eeqb+uHdZTkz7Fv9IangW7nbnOTO7npJkChx2eCLhog00sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KIhbfMDy;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676D5606A329
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 13:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676D5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KIhbfMDy
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9495d543b91so717281685a.0
        for <patches@lists.linux.dev>; Tue, 01 Dec 2026 05:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796131966; x=1796736766; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T3wdSUtvh3b5noX4vPr7Kanz2WiFkhEv7ivn6i/6sMA=;
        b=KIhbfMDyE/Bp3gfEN1V2XI7Khsmii+GfMmXZ0gUlvq/0Rz3kBT8KxO7VfD5MmPgKJq
         /X6qontQvCqrSinW70Vqjwkom3E87nVQeT+y3Qkihvc0MfarA2IEMyPkQEOZN4+M26Ud
         I4q2VOMHf17XtOlBqr1elVr7x5PTr1VQ1RB/WmonyPRCiWyR6k4y7jfCw4poKb+cFx58
         kcpdza9PJoezsuedp9TOQsAm7/5rCPL6TeYeXRg2mjH1mxSE/7ak6RWPVZxcN3V7shCw
         sODXnlHhwv2CZ94kzI6HSpR3r7uDi3J1ZQScZAKi9q403nSxqH9bpRcdFefzHVk7d8Ya
         UJkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131966; x=1796736766;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T3wdSUtvh3b5noX4vPr7Kanz2WiFkhEv7ivn6i/6sMA=;
        b=vz3QYUnsM49T6liiX4gKG/txoZbcMVTrEpKer+dtbgnwny45IWVabNGcIVKLZZtzw/
         rTt0b3q6DYYM639emQ/h/RUTTVh0KHu5Qe1yIIqNXjjXcgefYsGnglfbcfacTcupwgIY
         ep75slhke25exvYmzOCxXqdO0ZDa45ScEE/UKqNFvrql92Ncl6IeyKj8/OYst1kS8dOV
         yevTkOi9tAydDkKUOqeueDZTBu/HXL9beeYQ5NtBU0Bteioiofsmx0d9hosjB+Q2fFwF
         ugJt4qRuNoOu3BfBKtOKXF+5QsO4yOlrkGAFmqIZ5Qf50yWLREHNRYW5o6U6vklzCwMC
         x1WA==
X-Forwarded-Encrypted: i=1; AL+hErFvaSHDDboTf4asU9ZyMQQATldxTiEywlVQVOrrhZeKFFxLbN/scGKf1Qhe3jilAVKAohX46VV/@lists.linux.dev
X-Gm-Message-State: APuU4Z+BBJM34hjoMd7rGJ5U2TzNdEcgigCALRk7ewpyyi9WB7GEs3Mb
	eEHNJvSriKzRHgsxp5InCtqFKympSrpplAZBiuEtyy1Jd9YFF53Tjj/gwodklr/NI9Y=
X-Gm-Gg: AZFdTZeLtXUc7haqYeXUOz+ECg38SBrKhjm1h6ZzrhvtWHQkS+NjicPzqEUSNoM6Yi6
	Np48V4ESUOow6aPKuWupzmSXVfjq6BHHhLepqEbT2hb+Qr9Igze6/M/9s318AKsxOAcYsr7neTm
	MSGPYHTLYFKYaMrmhVfgoH2bdXLI4oUHEFxGlVrYw0Gh/Lw1z3YSfVcMo6LPkmeet7pQV17QyZY
	fZBQ44I49KU3LbMnvBXLrdcVv4TMFLPtVjSDfgYy0ncTYEl75tAft76qzlQ8EQ0u1MdCcHaD0K4
	a6+WdaVlkkFHMwpX61FzSVxDi9em9KE4a/y1QDO9PCDkRvFK9l1MYw5Q99fPj5m36EK3TTQodn8
	XxHgftRuWtUnW2f0Cyj2Tu/Ph2vsqIePt4mwjqV1pYCRsDNn4b0Wb0/jrJFDULJ9r4X+0FaKPCq
	3BFFAcElIQZ5DnbCh8Hr1ZE4Fmbvpugm6YJjN3IE4iiDDzUb/Br3PR/LJZF6WehW8juMk0RjiCI
	Y/i84N3DUeJkKNJs8FTYKl6tYqMPysaxKHBf9iPEDEY+85ha7l4z/Ddj3j+HmaS3rWovPWuFHfh
	90b0
X-Received: by 2002:a05:620a:2401:10b0:949:c503:ce40 with SMTP id af79cd13be357-949c503d18cmr4657980685a.56.1796131966198;
        Tue, 01 Dec 2026 05:32:46 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a0175c67fsm1808666185a.31.2026.12.01.05.32.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:32:45 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNyP-00000000obo-0T2P;
	Tue, 01 Dec 2026 09:32:45 -0400
Date: Tue, 1 Dec 2026 09:32:45 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Reshetova, Elena" <elena.reshetova@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Dan Williams <djbw@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Alexey Kardashevskiy <aik@amd.com>,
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
Message-ID: <20261201133245.GE1856591@ziepe.ca>
References: <20261123083337.2731019-1-aneesh.kumar@kernel.org>
 <20261123083337.2731019-9-aneesh.kumar@kernel.org>
 <20261123152738.GF179082@ziepe.ca>
 <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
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
In-Reply-To: <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>

On Mon, Nov 30, 2026 at 04:18:28PM +0000, Reshetova, Elena wrote:

> I have a question on this:
> "Independent host audit must not change guest-visible
> data; current CCA has no separate host-audit measurement operation."
> 
> TDX is the same, i.e. there is a single command on the host to collect
> measurements from the device with a supplied nonce
> (RMI_VDEV_GET_MEASUREMENTS in your case, TDH.SPDM.MNG
> (GET_MEASUREMENTS) in our case).

TDX is not quite the same, RMI_VDEV_GET_MEASUREMENTS requires a realm
to exist before you can even call it, so it is impossible for the host
to get measurements at all. This is obviously broken and ARM will fix
it.

TDX at least doesn't seem to have that limitation, but it does have
the issue that the TDH.SPDM.MNG always changes guest visible
information.

So the TSM driver must block the host from calling TDH.SPDM.MNG once
an iommufd vdevice exists, to prevent guest corruption. Intel should
correct this so they can have full host audit as well. I imagine this
will just be some simple ERRNO return.

AMD seems to be similar to Intel.

Jason
