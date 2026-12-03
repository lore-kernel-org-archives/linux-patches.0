Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312414;
	b=OVLiYU+Fvu81qfmLQ8zVnDiCDlonyOTu2KpSB3ncMVot6SKeoKXiJ2P4WCw/VKYs3xv6
	 iqCuqwqywjIMYL4LAax4TKI1gTq3WR0owMoYL5DGm/gVHTNiw66RutIt9MMszT6w/reLb
	 TnjT2t8NbokkxEZnpKRww+TmZnKpQXK3aHTjZoFPLffgnoR6JbDO5WOc0vHGer3xXrrTd
	 D0b+oLJgvDUbuIoPzarMDVf/b733OAxtPRhVZZBNM7HPolj7DVWirgOeoVFGCmh+lI60L
	 jIqWV8ptu4FvXMMUACVF1m8V2IhlbtTj+ew9elNCUI6KykYG1wpPUL6Fdm81XCjSEog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
	b=3OTscWBQYyBSr1Qt+D4HTR29cbdaJnSUCPK/uAY4EWOEi9cpPxu/H0g614WhC/PMNLy8
	 J+3qa8Rdgxd99uXt8Khmy/xo2JK+z93jjSCvdc7Oi00jq/EkbXcYZTAGvvOG235Q/+SEn
	 JysuflbUPRLwjypjffZxgtgPBnxmLBeG6x+V7snr09lF5tdDSqt/398ss+9HfhYqoVD1r
	 PaZWjrhuDkHW9WMeHje/znskehvFK8O2fqKXpmuvrAD5Gcg8Fo7zD4bDAiTSkrri3tkAM
	 qg8qwKRnA+NUMeFT71o7+oWUQTICX/R8NeLSEw64OzX4uPZWsUhI6O7voRE6qKhokUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=D4OG6NwZ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB2DF606A32F
	for <patches@lists.linux.dev>; Thu,  3 Dec 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB2DF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=D4OG6NwZ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso423147c88.0
        for <patches@lists.linux.dev>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=D4OG6NwZatMRVB1wt+RCsx1yDBFwvD5DU+DvBr5atvxtRi8TktJdj+jwA5rx5LYs8o
         Ex8eLWgAT305Hks5n6b0H3WA7+d2cTh6cWE5HDZC+so1kJSiTXoPnsFsNwU871pAzzTk
         3ZttTGtfOh7z4PUWxaN0sNpD7z3I5fxBt0USusImcRJTpLVZurXK4iDnnadm4DV0q28R
         4na+O2YZXdzo7Llx31vOh/WZ71qkDtq9g2EYeNdisCMand1E9C2dstkXLi5GduQg5dhO
         J9Edje2HDmDKbHeweE5m3B+6FaYEeDxJOrV5tsUDNiLzD2Ycwgnzs7rX5HVQAM7kyd1h
         5tjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312413; x=1796917213;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
        b=I9ejfY2LpqxvZVoKaeyY9JcuedX+VwysurYMmAIpBIcTB51Z2sDpLblnjA+ZfT0wA1
         mIFpfeV0fEzMszQEpWYouSwpzxYcoFIDrh6tqIYHq+rdkjnfBTBslz0JzQdlpaFGKew4
         tQ7wTrtLSe19yosN9IT+rV84NqA4JYTpRB0/riYDpn4ROES/KQSp0x5uIZbrTyHHHSZf
         dYV3XEXEFr4HP2sGfCzgmLnUJ1BVYKg5OShKkyq3/6EsrOOSANIGM7FdmOLZJenqxKH8
         0ZAPW65WXRCx33I6sqeqSyKUq0nuIIQXplm6t+G42cCLqTX6yDH8HjSrDcRcVAJc92ek
         asYQ==
X-Forwarded-Encrypted: i=1; AL+hErGTcUcRjeHoXIaoeSLY+JPa1MP3Vb36f7cTXL5nxhmXhWA015rPmLMePvQGPjhKBw4E2W7xF+Pt@lists.linux.dev
X-Gm-Message-State: APuU4Z/yQAbAyrNSuMG4OfdjKMIOIsZ1NqYHv05wqVzYfydbG1PjHGL2
	ewMSz7TBv2sDBEO6RHcBRJtws0fzsTKiIMNrsOPzAT8pC/N2bkK6hy2z3CQ3p2oqwoI=
X-Gm-Gg: AZFdTZcMHTIKwvpr+3Ty2iicYVNjxfdvvbzH9ZFWoM/0FWv0Xl98Faa9ElnFhfnvFvX
	DMTdPeVRbfxwph5rzTqE6pcmP6TCliFij/dnuDnX6Mjma/um3jJkOzbjFotG5A405FGWSa5KSqI
	ohiL1OMTAreiBpSKwx0hfMjwO4ZQHRbuS6W1p4p3VTRDacHtCPuloxCqUmM6OTZai06boD/jLxP
	neRYzZMFh2d1rXSyXnr05PNP1RlKLkD/8D4egpesZbtYGRQA5G1YXTxcFrZ71RXRHS80lv/I+Y3
	8LDQZagoNMX3dkdvew3rdHGrHO0NUs+lxNwm7n0jte7QLauReh38jyavSGwDeztwQQZEM4C9ag0
	gxy8eydyBcKm5Bf3Mhuke0Kbp5+60eAoeod0LrCs8k+FFPHto2O9RdUS9UTyJLfH0lobD4VhDzd
	a++BBNj3mNRXZf9uUwu1mU9bWKic7LVEzNQN9FCqbvgjsjZq/6A+X2ytkbMBkZZLJOSIkgUlbX0
	+Ku+e3Ez953bD6rOaD/kJ3jhCMLa3U2LHqSHrTnVvw8vnCQ3Is6h0R7mppKu557dobfthnQXBvL
	PO8=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690;
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xZ8up-00000006liy-1Iqj;
	Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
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
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason
