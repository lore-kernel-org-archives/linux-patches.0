Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094387;
	b=dmym9H0+uIp7exAhRjvEwGDcJG8RMg+FP01c1ren6qySUfKozPaGY7hgwQzVrct3sV0i
	 ShLzM6JRT2EBoFdBAlSGumuOj4I8BP5T70w2+uOZH4jLwBfirx3sR2WL+kxIg0Wc0opdS
	 IRSemXRTsrwFZBIVGkw9i8A1cwLeBm7L4Ra6aRX4k6Rw8V5vnkC8xtiJFcV9gzMU3DnpM
	 bWpfBmLBnOsDight7mGUEyEezlNmlxwOo4q7WGHg+H6gO5Mwlsh9xlqGcaBwVhrDPKlms
	 PIojpq2UzChsqAc36OPX8/nTbQiYkXF53EMM5SF3vu6yLzqW4/XQKVUCtZAB18Pj1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094387;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zexCX5pmHrXBZEW3psBk53ZFDvvdBsztBbdjvB7xAUY=;
	b=KDNwTrrtEcqiSKqU/xq2Z/gtfCDLP3qRgYu6vuVVGeDW+kmOvVaoLo7rNrC62rMcLucw
	 HmSMjzB+1BRMJn8tv4MlLgptsoo1ykw2s3/TVpVbkK3mPVwzcxroUOyYRqKb2zAeTrTCN
	 2V5O01argwfszZ9WhC/7HT1kjcmslEahS3vye5oCorIexOv2fePnlOo402VLSkV+3nbd5
	 xhDNrOVUTp3LrKoyGhOAans5lkjkzHHgKTaw/r/M1KlQKASBfpUxGCbYx714QxbJhxgiT
	 SBh3qdcXtJ/f/BOju0H/Vbyyho4LBW4FFcJtBMhBwowI0lZxlTCh5UYEa4e5j9KN1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B9E606A320;
	Tue,  1 Dec 2026 03:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B9E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C99040E0219;
	Tue,  1 Dec 2026 03:06:25 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id tK8HUET-Xnbe; Tue,  1 Dec 2026 03:06:22 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 3ADCC40E0140;
	Tue,  1 Dec 2026 03:05:57 +0000 (UTC)
Date: Mon, 30 Nov 2026 19:05:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Jason Gunthorpe <jgg@nvidia.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Michael Roth <michael.roth@amd.com>
Cc: Alexey Kardashevskiy <aik@amd.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	kvm@vger.kernel.org, linux-coco@lists.linux.dev,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	Lukas Wunner <lukas@wunner.de>, Ingo Molnar <mingo@redhat.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
	Yeoreum Yun <yeoreum.yun@arm.com>
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
Message-ID: <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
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
In-Reply-To: <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>

On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
> by confidential VMs.

"The driver provides userspace interface to communicate with the PSP to
request the attestation report and more."

So "and more" is no more?

Nothing else is going to need this thing and it will get hijacked into
attestation/?

I guess that's a question for Tom and Mike...

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
