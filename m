Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138730;
	b=zqOSTV/47GYVEJ71IPhrf68iwSGXvggIeDaKXl8NnRvQufk6VoRBL39p1PIAiPNViVIA
	 iwpoSmgcEsLA4Zm/EWOqNyEZWJQx0Zzdvmx/CMhON272RaxClvhgpPCeOcNRXD3PVTy8+
	 Tkfr3y7lfjgk1XH100sd3mizj+SBCBOPozgzPBoSHMhtGElRjZJ0tp+M8hSPP6YzsQt89
	 Wr9RV+GAC6NmGMgrOPQ8hodeFK4Meq+MusS4Ufq5Ey1Ziw6VpysWOxqGXy7l0Xp8qqAzO
	 xgxNjbEtWI6BkSg3ckqx1G4ZouduaaIYgTFlzwZjPHWQjGYgKyNjQgxfgc3J2P1voGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
	b=3vVjr1twd4/vRP5eLP0bDoYMe/UyYP6dCGawQB1TsTyjqx2lfW9VvzsnQA1z7eCQUqt6
	 bgGi78tZMc85RNk8bQHZMgWkbj6QW3giXzKRWimIFDpqBrp5PtydBDQ3OzgheCqeHTWF6
	 wCV1g9pVSnPyDeV5sW+17keRPNJI0sgZiMJ/WUdLMyH1t+nOkaJcAKkjx+kHcwkZkVVW9
	 PFt8HloCSL3m8//PAR8OjKzuA5ZejZWo8AvI2gwPfmZG1p2iqxp+CZ7K8LyeeDIZx5v5T
	 lhAi07zhmtJXEaGHB9rDtS9CD5notfV4MujA4IluREzafcqwRSnm+oFzMA1vpd1L6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d+vpJxcd;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D50606A327
	for <patches@lists.linux.dev>; Tue,  1 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D50606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=d+vpJxcd
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949657a20d7so1063685785a.1
        for <patches@lists.linux.dev>; Tue, 01 Dec 2026 07:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796138729; x=1796743529; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
        b=d+vpJxcd/FPji+9wD71vSvtjzIjqTwj4foH5l8wn8PydlnVZNfGul7IMrwcyhL0A7i
         5DD+Zu2A6Ug4eyExZ2IaclMvoZXtJHkh9OqSbWCipirAIiWb342o0OyzkOMKoH1t815/
         qQc34jKzUMtUQhrQ2ueh9c+ohJTJViorMwfqc+zQ92XX7TsVu72F0KGDZrNdTBpgCZhQ
         VqG1W5FFy5JY6WPTjb+m+exe/B8fLDr21UzzaTUFL+HV0kCh3gZ5Q39zeJs1113uTpnw
         g4vlZl7AIT2svRf73ypHZvXtavpBAxEyMTK7viIqEBmLnmElSAqi9Za6BV7+BQ6M7Jui
         UOCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138729; x=1796743529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5qOwTnbi3p5z+1W0QlFPO69v4Q8Gq+doCqi3hPHyhK4=;
        b=qEvX1bEVMwv9TD3uETtCxiitUh/fMcT8/TXqopH3r6H7LBiFs2ZbL6Xceo1s9Qsg1d
         pXZraa4UqEYhrmdpW3yQMjspIEZkE1UcaRylN6uZaSh55DoTTBrw8+PTzc6D2U5QAV74
         3PoF9noa6e0kwRb/DVB1QjiyCo/WDK4B62Ar7jDq/YQfFM+80eWmBMvg7dUjZmXvZCkE
         AUDKHQNzSWTsw+o9zvPjib6dyI5xXy5uEG5GdLO3e9KKGO1E64R/dmBMZP64O2QGB0Xz
         UQG2/AmcccpF3BJiCC15F7mAcSqy31gJNMuSQJgW6GRPVE28Wv21N9WkwveRWx0/QAo9
         1bmQ==
X-Forwarded-Encrypted: i=1; AL+hErHGS9DEFx350dOdAo6w55Ke3NX8qpWnY1EAeFwNPuHxZ79chcvl2dLc/p06T/hfIpE32y7ZlNW5@lists.linux.dev
X-Gm-Message-State: APuU4Z+Q51EpuK6o+PWrh0MWfe1eiVP4PogcpFUBCdD3TG6vKhzJ69Fs
	kpQ1H8My1kIyQLumpC96p1TpyLVs2MZ5GMBg4OOpbAlRsC/uuM1tNkb1zxprE28qt1I=
X-Gm-Gg: AZFdTZeBcAhwYb1Q66qhmRPu35ps9xH36lE/0rMyRXO8F+3feyLbOEbaRQEZc7ND2hY
	MLt2qjK/pYdBHIHBNarAM6DUXKyfbN53xeb6cD4eJ12dHTw2u22+OfAfggFA4QUi1fGNtr6y7qo
	e+BKH1OzbNpsdLuaMK1hxP1toY3MPzoXrIWqeYkXP8jmCl/U0H0O6YAChL/rvD5IT6J+Oyq8Usq
	1GfsFiqd0wzUHUFp8GsR4E5zqt2mJokQozoz5sh0L2QU+Nqbot7aLA5oIzQoT0ByaEDkVvaovjK
	FA2tNs20w+Ljnldby87xYqMUZc4SEmpH43NoxGzvnkcHwwpJT1xTBt3iaEYe/wUqw8tbU3ENv6v
	8adRQqzl3NHZAHJCYMBzzTBGOqwwBn8klXqUAK+GgU6HoyTcY5n8mnsZ2tovRjvljHa9XGHmaMU
	iKPaICWGkaa3W8WiSHNMqtkxI+CShkPOiTD/YiqTBDs2c6x/cwwW0Q0SX5ZpBO+gm37pRFX60QP
	h17dGpveiebwqGf9VU726yMDdcZcqFFuEmbUEEhDqHb3tcuFOnnEqLERnasDIBB/Fus89bMM8yl
	nTGR
X-Received: by 2002:a05:620a:1312:b0:949:7acd:3c47 with SMTP id af79cd13be357-949ba69d1bbmr6634159385a.0.1796138728868;
        Tue, 01 Dec 2026 07:25:28 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb35005dsm2847982985a.11.2026.12.01.07.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:25:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYPjT-000000012kI-2U8T;
	Tue, 01 Dec 2026 11:25:27 -0400
Date: Tue, 1 Dec 2026 11:25:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>, Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>, Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>, Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables
 using CoCo shared memory allocator
Message-ID: <20261201152527.GI1856591@ziepe.ca>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-5-aneesh.kumar@kernel.org>
 <awQd81MwZqi55gf8@arm.com>
 <yq5aa4mybbmv.fsf@kernel.org>
 <20261124134621.GI9566@ziepe.ca>
 <awhVoDXluqpncgcd@arm.com>
 <yq5ao6b83o6y.fsf@kernel.org>
 <20261201132156.GC1856591@ziepe.ca>
 <yq5a5wxd5an6.fsf@kernel.org>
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
In-Reply-To: <yq5a5wxd5an6.fsf@kernel.org>

On Tue, Dec 01, 2026 at 08:08:21PM +0530, Aneesh Kumar K.V wrote:

> Yes, the allocation size is a power-of-two multiple of the sharing
> granule, since the sharing granule is itself a power-of-two multiple of
> PAGE_SIZE. However, is that the clearest way to document it? The code
> does:
> 
> 	cc_shared_round_size(len, &size);
> 	order = get_order(size);
> 	page = alloc_pages(gfp, order);
> 
> Would it be clearer to describe the returned alignment in terms of
> PAGE_SIZE and the resulting order?

The API is "The alocation is aligned to the request size".

You can mention it is over allocated to fit the platform's
shared/private granule so is very ineffecitient for small allocations.

> The ITS code already sizes its requests assuming that the allocator
> returns memory aligned to the allocation size. Since the new allocator
> preserves that guarantee, I thought those requests would continue to
> meet the ITS alignment requirements.

Sounds great

Jason
