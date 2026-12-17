Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522184;
	b=lasCKtRnUmkTDBMLevct8QB63gJCvVLa8STgwv4/T1kbL80NRNs6IK5cnKn1/wqK3Zcz
	 QEMpSn/Ju3Csp+ATbr+fYzTg7+11Rh8go7IbpKx+HXReuZUBF4JJCQUULCmUnIg1eUO9T
	 LSEubsvwBcGM5fNXzdQnzQO+sdAY/DWXqH5laGS+JjV3UC0ut4KHYyB5OzoUgJO3ZgXWV
	 kkYRdAApVW17y1VVyl3uCaza4s0d5QazUlR+ixuy8xDrbxad15BkRfUd1XSUrSfuhXBLr
	 mRgjAOz5SZVEhXrmnn3selWf+Np+664dLfFhLjTb9q6fl26EorOTXfDBVUI2081h7vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522184;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=;
	b=S6fCGGsDYxZyFO06fClpVXOHv2jA0SzDz3ijSc0Sj3jTFSpTX6mkzy0ashmDzKDS81IR
	 yhrZLAsokHVeM8a0NnJa6vzDtWDWh2QxZdrm2NOakCHYD8c+AZR/VbclKToZdSTjZHU9C
	 E1dywOwEcJ64z9DJwEfvKBWqmFB6oIVlRus233zFSp1/CY4On8mw/Ev+NTe5NBhgdiwRz
	 hNss/S1FTu3Yl5pMsua3yG8fc1xEKLuerxgRoxgrBK5b7kIhPJMiVRSKqRAlLOsE6JCfe
	 Vm1KD1A3s7ZT23/dsCJtln+SxkiOdQRV8v1zM56rsDdlmlKYpTY6TUHu3WEIhukmX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKq6UBzz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F395D606A31D;
	Thu, 17 Dec 2026 15:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QKq6UBzz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98711F000D9;
	Thu, 17 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522183;
	bh=sPhDjasE2VKOfOMW/lI3obh9UCS/Gpim0brnZVybuYE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=QKq6UBzzcBh712gjIdKs4IXl2fjxgQyLDqT6/9bl0LY6BtexPYsBx3wri1n+Ab4O5
	 5CMQvh6dpfvNcCZ6yuN3xZ950h9u9WZ9qkLrEfbEPufbt+9RFEJMpAY5cGLj2Ucpc4
	 bLQPBaCC+N28mL9VibSELeIbYUSy8XjP9VG2FPyxvrwRoUqp02xEAAjsmA0mSoLYUY
	 n0Avn2lo2UbWX8ab0lE+B3V5lS1JFfXxglRLjg0dOUg1hxdg3BC79FGv2Ffbk9M7kf
	 GfWlKLAfEt7+9Xwoi9sWwSTu+FTu4t9lv4e1fQr7K8MCTmhTqC/WdOPkqZV8/SIOWw
	 MQ8JqpQB4YPbA==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>, linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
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
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <785450e3-7cd0-4ed2-99d6-85abb82d4b9f@intel.com>
Date: Thu, 17 Dec 2026 21:12:46 +0530
Message-ID: <yq5ay09nj4ll.fsf@kernel.org>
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

> On 12/16/26 18:42, Borislav Petkov wrote:
>> On Wed, Dec 16, 2026 at 02:05:19PM +0530, Aneesh Kumar K.V wrote:
>>> I meant the CoCo firmware stack. As you can see from the existing x86
>>> callers that need zeroed memory, they do memset() after a
>>> private-to-shared conversion because the conversion can modify the
>>> contents.
>> What CoCo firmware stack and what does that have to do with zeroed memory?
>
> IIRC, there are SEV (or maybe it was SME) variants that don't hide
> ciphertext. They change the memory encryption key on conversions. Reads
> after this see the old contents, but decrypted with the wrong key.
>
> It's not quite right to say that the conversion modifies the contents,
> though. It _looks_ that way, but there was no actual write to memory.
>
> TDX also _must_ write to the memory as a part of the private=>shared
> conversion process. You get machine checks without them because TDX
> endeavors to hide ciphertext.
>
> Aneesh, I also think it would be a valuable exercise to collect all of
> the "encryption" users you are targeting here and explain what their
> properties and constraints are. That seems like excellent cover letter
> fodder.

I will do that as part of the next iteration.


-aneesh
