Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998221;
	b=4UbPmUbmJGFXGYL215o7viHDqF89vIA7KS+SOuxS70U0rKyPzRY5uF4WbHS3M4i+pndC
	 BYydth0oTe3dHzw+FQMwsXhc2cTrCY5n0L1Z+aULMzViZzeveSkgG2fg3qAGv+LvgxRHF
	 /Q7Fjt8/YPUue6FEESz4zmxiL34eIXfPUOzxZwCFlDTgwuxu4pKPfMy6osgymKoUfXs7+
	 e/T07UWVdKzdMzO/89yVkjD4Iloqsr0vQ5b3Ihj8yq4jyDoXeBZrvT+XXtLB5TZ+C9jdL
	 1Fg87+11kQ0a5wY2BOPRwsehCQnDOJBJdLXDuOdE3NJHe+zjtLpfIwqCBk2+k4d9oZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
	b=MkhPv8IooAm6L8g1bV4K5aCMVna+Qowk7JMPmpH9CvU1LOt3sLFuv0fj0CG4Sb5FXaAK
	 AJvVmu7KDimKQOhUNhClfPO/ZsRf+DJvAC7nwu7VdUVpS4AYLAa3QALHMAHeoF8EY7WdI
	 0VjqUDK0h8Gk/XhhVVy9QGAJskTFAk39MqHJS4speFUnkdBrciQDShCTKcFZ48pwNYdRg
	 GgRp9l5odp8uE6Rc7U/ml2a2/cHabh9UwC5C3bI8eKI5dbgLnA0btXXtO2mvmVQ0l8zr4
	 +JBSh5pQOyvTskkHEI1iAigU/etq1RV/MHq6upafTgp8hImAJ7c7LHH5gMEEm7F20rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Tka+RKIR;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70290606A31A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 14:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70290606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=Tka+RKIR
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9497a167a6aso73637185a.1
        for <patches@lists.linux.dev>; Fri, 11 Dec 2026 06:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796998220; x=1797603020; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
        b=Tka+RKIR+yxcKlqyobCvQolGmTMcjWboQFIAQ8vuw+3rZG8v++jRdjCCHBZdC5KBQO
         jQHR6uxfvorU20Q1qTlbT8N8/WGCBseUwy4VMCiw+JS+wiuGKRmr7fxZ9fFs3fb8viJi
         tIX9bgaSzH5QsLFZJTWHvy98ZrX6cWuxH3HKoo+CWANQk/KNVsXcBlwbGZAK9K8mXkiV
         vuprglSIBmxtBJfO3WY2tO9pP6L4bGgirb2u+K8aV9NHmLrjZ9XoydvNptbNckA07+Tg
         LZy/h8Yuc66P6g4eDNBeP2M5842+Lu2gfkwOH2AVT/tmRlbEpqqBb8RuiUfDrVd0sAme
         Lbow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998220; x=1797603020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUxVG4KzVRpKuSA3Z0528LLxYUKuGih/257Foh8SZwQ=;
        b=T6sjJn/LouAgAe0x3jKtFEm+gKJIDoi//bcPwdZzvGxXs7TavHbr56/OghDVUeezuG
         AMVbm1koWbishD+Uihzzhxy77Toyg18i97dyLlJ90aXeZ4AVJhfpBhnjeFOzPPgZ9zh+
         1z80k6uPBSI1YDW2ZP9T8iTMzwdhlUR1H6qqfGc2RGxn2ryBDjFiP/026xYD//SfmmjN
         MX07e6yidY34i89cMSFJILA6Pp9bhZD4dihEC03jHukSbzMRv8lbBGnGxLSY8C+2pPh8
         jIyRlNk9HJvZ5rsOO7h6nBMPn9gMEL6/W7k7AAd+xyha9TgUzLUGwkybDp2Jep9zDzY8
         yVRQ==
X-Forwarded-Encrypted: i=1; AL+hErHBUrgrM35bZawb6gguO2soXM9UyYpi5UOqyjkRoVey8xTFT04VlRXJYNeP/i4PbuXNKl0DWqCT@lists.linux.dev
X-Gm-Message-State: APuU4Z+ZuvyOzl0d6DqtJV6m28NlOlWQkUsZ0QMDVNs+4C5xv2Gc331s
	q+WQ+tJ6JQ6xFFRHmZfle+Yh0Q332phJW7do76ZSSlJDqIjSoToNkttDx62GpCur94Q=
X-Gm-Gg: AZFdTZerPGoaS78t9HbICj6bwGIteEwRXUNvHqqiCzVzGjUz/t3PKmJyizBUxQvy9e5
	1VPGE1OrcLLuomfOcmck8dPIyZfsfMvtniZ7bUyZcQh7RoHCuv9k0GPG6eRIIN5BTHXB/11DFBF
	znWA6Vvl0n9CD5qlizZ0QXK4CcAMpWOqK74OWXOv1QgbX+KBdkJflNb3AwkIgwHArKxXUrPVzh8
	LMI2CFBzhZmnc5snBK0m9RDHbLLx8WkKFOuu5lU51U3Phw6tr/XBV+uqsrDO3P3IP3uYbJqBGd0
	yIryLSjjJO3pBeK7Q12+aUR+CJNupoDdS2Izu1xrV1DehoFzoBIKX/Cvk0t8yxHfxeYaOIFN7uj
	sDfwUyzogkPy2S4rNdVzOUxiU891n3DVUtw7zp/AzLQHHa+AfeM9RN4DNtzSQeJKvwZlUa7kpFB
	JldPv2okX/P/9/duQNqbT2E5d7Xh8Gsu8+ac6AJBUaysZLG4DBDkDRSptW5zzAC5SseHDK5/6A6
	E0YALMKUVvO7TGBc1Rgelk+Q4aMTdR0hoTIVQoCg2sSOJZzQRc39mIwtS32nU1Eh6oDfpOjv34y
	K9PrkdVnHbghWrC5nJb1zlg4eR+YxiNaORBLlfu7CTJRtLLHljA1gFdAc0zuUUwI1xKSwJGogQy
	9tmbPokhMZbS+81tqWIozGDSErq9fOyE=
X-Received: by 2002:a05:620a:4045:b0:949:698f:8beb with SMTP id af79cd13be357-94aece17608mr247268385a.5.1796998220094;
        Fri, 11 Dec 2026 06:10:20 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c15f4asm246262885a.25.2026.12.11.06.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:10:18 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc1KD-0000000Cpjr-3DvZ;
	Fri, 11 Dec 2026 10:10:17 -0400
Date: Fri, 11 Dec 2026 10:10:17 -0400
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
Message-ID: <20261211141017.GC2497031@ziepe.ca>
References: <yq5ao6bd9tb5.fsf@kernel.org>
 <DS4PPFA84FA90FCA130DC05201B99F39CE9E74E2@DS4PPFA84FA90FC.namprd11.prod.outlook.com>
 <20261201133245.GE1856591@ziepe.ca>
 <0a5cd563-bcc3-49df-aca5-9f0765990a45@amd.com>
 <20261207135024.GN1074888@ziepe.ca>
 <fb363146-6261-4c1c-86cc-37cc41e209df@amd.com>
 <20261208133412.GV1074888@ziepe.ca>
 <8ee00526-4c45-40aa-9b36-c3282d4bcc6d@amd.com>
 <20261209130025.GB1074888@ziepe.ca>
 <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>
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
In-Reply-To: <f3377462-7e89-4d7b-ae1f-b09e43746726@amd.com>

On Fri, Dec 11, 2026 at 11:24:24AM +1100, Alexey Kardashevskiy wrote:
> On 10/12/26 00:00, Jason Gunthorpe wrote:
> > On Wed, Dec 09, 2026 at 11:35:18AM +1100, Alexey Kardashevskiy wrote:
> > > > It is not multiple devices, nor is it locking "in flight" it is you
> > > > cannot disturb the VM's context from the host.
> > > > 
> > > > The host cannot fetch measurements while a VM is running if that fetch
> > > > will cause the VM state to be mutated. Very simple statement.
> > > 
> > > I get the statement. And the state is "digests". What I miss is how
> > > the host can mutate the state to corrupt the guest. I am missing
> > > some assumptions here or I badly misunderstand the specs.
> > 
> > Guest triggers a collection
> > Host triggers a collection
> 
> Here Host should stop and wait until it sends the digest to the
> guest.

It can't, the guest is not required to issue only one digests call, it
could do more than one and the digests are not allowed to change
between calls. Right?

> Because it is lot more likely that it is not Host but Guest#2 which
> triggers the second collection.

WTF is guest #2? See my email to Elena, it is fully broken if guests
can cause digests of each other to change.

Each and every function gets its own digests storage. That is
essential!!

> > No way, the device is free to change its measurements on every fetch,
> > you can't guarentee the digests will match like this.
> > 
> > You must block host measurements once the guest can view the digests,
> > or provide an API for the host to do a collection without updating the
> > digests.
> 
> I see digests as 1) a trusted component of the measurements 2) an
> optimization to know if measurements are still valid. Correct me if
> there is more.

It is not #2 at all.

The only purpose of the digests are to provide an authenticated
channel for the TSM data that flows through the host because of how
DOE was designed.

> When the measurements change on every fetch, why is the guest happy
> with an old digest vs fetching the new measurements every time? I
> struggle imagining such device and if we want to ... reattest it on
> the go?...

Measurements are really only a point in time thing, you capture them
and use them. If you capture them again they can be different, but the
first capture is supposed to constrain what could be in a later
capture.

> I remember your colleagues asking me if we can read new measurements
> every time from the device, then the 2) goes away.

You must always read fresh measurements, the guest supplies the nonce,
the nonce is random every time.
 
> Anyway, the PSP fix I am thinking of now is modifying the PSP's
> DEV_MEASUREMENTS to take a TDI context (in addition to the DEV_CTX)
> and store the digest in there (+special case of TDI_CTX=0 to say "it
> is the host's digest"), this should do, right?

That broadly makes sense and matches the API that ARM has so I'm
confident it will get things much further along.

But there is this 'tsm provided nonce' flow we haven't worked out yet
as well. Hopefully next year I will learn more about this.

Jason
