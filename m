Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143080;
	b=WD3E6Mud4j2x7lPWMwymbu9k7rGb3QlkW/4Di17/jczrSbM3avEFX/mT62fptUfhtE+s
	 JXT6gS32czpw1XhTTpbW7vTNOBhbl9TX0RY+1kELq37t+kteydrjSqzPq0ZQ0ousE5HhW
	 rqXave8Hfmddadc+/MXv8lpH+UVHP7XT0Ae7HiVzoRkA1fiJDs7D3w5KS3KzMKt7dhI1X
	 +JvUrjNwv+2PbX/I03HDyQaMW7RdchaCobRigHNyWZqnO5RHj+K9Zs/agGyzhS/iuHNSd
	 d6hauh7I3Te1qbCeNdeLW0Ez1ytL6Xg8AdaAUM4sO6R/H4GKZzcoharZKZAhCa0ac6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143080;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=V3JZ8bdaaqxtUFWA4nZ4xdzaLgGlin/gELshMDA8jXc=;
	b=Y1IMhtdAIqr6OivSSKewq/oZWTstBfL+FGE7iKgQw81Q/BjEN2eVIRDRydtdfs38wf4j
	 aDtqlr0yCDonl1RGXwP3W0MgTUV581/QuKUbzduGz+TUzZZKzxg77kuxfdvvnuIVlzM1a
	 s9UZ71AAj9yk2RJn4t5+iIzQZO+tt44LyijiZIiHT8MvbDh3Hh7SutxTNvp4pnCukZKO6
	 a2G3d+Iwo1Oxz16jU8/4qIbmNIDnwBqL9XcUdfkFvUrWgWFbCE7djMMRaUowJ8I+4/PSJ
	 D2buCaXqjdwhJMTsuMqDjpm/FQ3BPapckSxFYcP3cuFwZdbqJ4ALV71Xl8kMSl1A01Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgjI8Dj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51A1606A320;
	Tue,  1 Dec 2026 16:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgjI8Dj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3C6F1F00893;
	Tue,  1 Dec 2026 16:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143080;
	bh=V3JZ8bdaaqxtUFWA4nZ4xdzaLgGlin/gELshMDA8jXc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=XgjI8Dj2xKAKOzeeJynacq1xSC+S8/ntb/h7SdJsk5NHAZ3ynMMbS2wzvc24VZ5o1
	 +Zil1PNmOZB9c3VkLOMQVgBCJfC0iqHN2PNCmhsjqeiJhbdaTy68ytUy8p7SrNaoam
	 vZRsgR54ZBxcR4KKXpsEC09dwpsLtE8nDoJmakYJzuKqXbzGKbKODS6qPPkegisg4W
	 9dOsdB0sHjPuWiqngsc19l98KWN+bJgIduGjBIR1V+TZ7RkVndAEB3paaHh75DKYll
	 YuUjZnAnYuU69+eDl9GFhn0bie8qKe6xVW+DAsz+vSIF1Q+drB7FcetUD6duPgbZiO
	 bhqPb+fBJaoow==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Radu Rendec <radu@rendec.net>,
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
	Sven Schnelle <svens@linux.ibm.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v10 02/13] mm: Zero memory during shared memory transitions
In-Reply-To: <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
 <20261116091137.94252-3-aneesh.kumar@kernel.org>
 <c6c28dd9-4312-4b2c-9809-29c537418df5@intel.com>
Date: Tue, 01 Dec 2026 22:07:38 +0530
Message-ID: <yq5apkvl3qjx.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Dave Hansen <dave.hansen@intel.com> writes:

> On 11/16/26 01:11, Aneesh Kumar K.V (Arm) wrote:
>>  	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
>> -		r = set_memory_decrypted((unsigned long) hvclock_mem,
>> +		r = set_memory_decrypted((unsigned long)hvclock_mem,
>>  					 1UL << order);
>
> NAK on this specific patch.
>
> Good idea, but this needs to be broken out to do fewer things at once.
>

Are you suggesting that this be split into per-architecture patches?

> The vga changes, for instance, are not explained anywhere.

modified    arch/x86/include/asm/vga.h
@@ -14,7 +14,7 @@
  *	On the PC, we can just recalculate addresses and then
  *	access the videoram directly without any black magic.
  *	To support memory encryption however, we need to access
- *	the videoram as decrypted memory.
+ *	the videoram as decrypted memory without clearing its contents.
  */
 
 #define VGA_MAP_MEM(x, s)					\
@@ -22,7 +22,7 @@
 	unsigned long start = (unsigned long)phys_to_virt(x);	\
 								\
 	if (IS_ENABLED(CONFIG_AMD_MEM_ENCRYPT))			\
-		set_memory_decrypted(start, (s) >> PAGE_SHIFT);	\
+		set_memory_decrypted_nozero(start, (s) >> PAGE_SHIFT);	\
 								\
 	start;							\
 })


The VGA change is an API substitution intended to preserve the existing
behavior: set_memory_decrypted_nozero() avoids the newly added memset().
I have not audited the VGA-specific memory encryption handling in detail.

I had intended the updated comment to explain this, but I can also split
the patch and add that explanation.

-aneesh
