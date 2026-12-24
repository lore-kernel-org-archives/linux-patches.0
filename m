Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105906;
	b=psTdPM2WY12w3Rk410Hcab3p1YIAjg6XQVLgrBAHXoVfLRwtue6ojWU31sC6IEXDf5vE
	 yXEtEpBYquqUxiOwRBYo+REpHjnzi36FSiYf4c8GSns3YQDvUNYQRCbFdl8h75mqJ/a60
	 PN71FLDVUSytxhPISfvEV2OZmzyX0ryNAUpiyzLj+d10L54dVyUj5/noiU8G4f0+x6HbD
	 sdqPbp0ybfdiXmB3IKpyyO6r3GG8hUctE4csVIIlpQIhIsVjrUJCUXT3omKQrH8dD0E+9
	 P+225xotpilR8fGeFzwf69DsG3iMe8nEu2u0R4xGXIVB9l4bSK8PE9Badl9OGUWsFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105906;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=18BSPo/jH7HIQoLYZuh69v6k9niabA9+r5/eYgQ7nyQ=;
	b=Q2/Yy9JAKWSlkH8lg6rKR56epSCXDzu+zHqCeVi9bnAyDZd2DAQwzIJYxNPegmhkWDJK
	 yHnVPJbULp9iwlV0dIda9b4EPR+rqO/qj8eqqETH6p8UkjzigfTPR3PSGgRUBqe1HSZ8M
	 acBwIrr7YpB+WYGbR00Ui2nhCQI8DWTaET1dso79CJeX/QDwIu9FGoMKa+0C3RJQ/72jB
	 WUqSQKU+U8UPs/F7Dnx2dAKg+gwwqtPv+IOWbHveGQ8nDdvOzLnfCb2ISS6tQEcEZPY/Q
	 e2cei4/UofSI3gTI5TY6bdUXOsJL1HBDcrpNn2zNKbM3GUZ2zZqUty7iTsWxTd7vmPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIYrnkXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F328F606A31A;
	Thu, 24 Dec 2026 09:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FIYrnkXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAAA1F000D9;
	Thu, 24 Dec 2026 09:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105905;
	bh=18BSPo/jH7HIQoLYZuh69v6k9niabA9+r5/eYgQ7nyQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FIYrnkXWw2vM7S+ULOz/uEj1VsIlTYmGZp3rE3DpNlXY4hEx8TLlgjJnHPIdMFvyj
	 JEFUfHC0seqAWTJrRyCrfD9Tm34Z7jcUnRgR11jxPCO9b4mO2dYDdQTKqJRuFq9Txk
	 lyQmGYTrqYyCyHlJwYMzIE5ergfOCsmlon5lt9nX2G0Mrnvs/J8qX8IPK412nVlMNX
	 YJWueLuSBuj9kkYpmOSiLt80HWtOAPFtEhRf9g2xEy3kQabjAcmbLxNgrPCy0TA/m/
	 GfcHyn+RKkQP85HqggbniwoD3oTwBo/oEqmBeQ6l553UiZb9vWs2OZyrNSs3Qv6BEC
	 e+cupANBKk+pQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>,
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
In-Reply-To: <db20ac7d-a1f1-4031-b5b2-ff592128d274@amd.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
 <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
 <yq5asdztiytb.fsf@kernel.org>
 <db20ac7d-a1f1-4031-b5b2-ff592128d274@amd.com>
Date: Thu, 24 Dec 2026 15:21:30 +0530
Message-ID: <yq5aecb73t25.fsf@kernel.org>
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
Content-Transfer-Encoding: quoted-printable

Alexey Kardashevskiy <aik@amd.com> writes:

> On 19/12/26 17:12, Aneesh Kumar K.V wrote:
>> Borislav Petkov <bp@alien8.de> writes:
>>=20
>>> On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
>>>> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assi=
sts with the
>>>> private-to-shared conversion.
>>>
>>> No entity like that on SEV. Only for some special handling.
>>>
>>>> The connection to zeroing is that the contents seen through the shared
>>>> mapping need not match what the guest wrote through the private mappin=
g.
>>>
>>> I get the feeling you're making assumptions without looking at everyone=
 else
>>> and imposing some of your rules on them. Stop it already.
>>>
>>=20
>> It is not clear to me whether you are questioning the description of a
>> =E2=80=9Cfirmware entity=E2=80=9D, or saying that a zero-filled private =
page remains
>> zero-filled after conversion to shared on SEV.
>>=20
>> If your feedback is about the comment being too abstract, I agree it can
>> be more precise. I didn't want to capture all the architecture-specific
>> conversion details in that code comment. As Dave suggested, I can
>> capture my understanding of those details in the cover letter.
>>=20
>> For SME, IIUC, setting the C-bit selects encrypted access, and clearing
>> it selects unencrypted access. Reads through the encrypted mapping
>> decrypt the stored data. Reads through the unencrypted mapping bypass
>> that decryption.
>>=20
>> set_memory_decrypted() clears the C-bit through
>> __set_memory_enc_pgtable():
>>=20
>> cpa.mask_set =3D enc ? pgprot_encrypted(empty) : pgprot_decrypted(empty);
>> cpa.mask_clr =3D enc ? pgprot_decrypted(empty) : pgprot_encrypted(empty);
>>=20
>> I agree changing that attribute does not itself decrypt the existing
>> contents in place. So if we write zeros through the encrypted mapping, I
>> don't see how we can expect to read zeros through the unencrypted
>> mapping afterwards. A caller requiring zero-filled memory needs to
>> initialize the resulting mapping.
>>=20
>> For SEV, my understanding is that the guest C-bit similarly selects
>> private or shared access(similarly vTOM also select shared or private).
>> set_memory_decrypted() here first calls amd_enc_status_change_prepare().
>> That calls snp_set_memory_shared(), which issues the GHCB Page State
>> Change request. After that completes, __change_page_attr_set_clr()
>> clears the C-bit in the guest mapping.
>>=20
>> I don't see anything in that sequence that guarantees zeros written
>> through the private mapping remain zeros through the shared mapping.
>> That is the reason for clearing the memory after conversion when the
>> allocator is asked to return zero-filled memory.
>>=20
>> I am sure you already know all the above details. Hence it is not clear
>> to me how to interpret your feedback. Are you objecting to the wording
>> of the comment, or saying that SEV guarantees that zeros written before
>> conversion remain zeros afterwards?
>
> Nah, SEV guarantees that the content before and after flipping the
> Cbit (or switching ASID) will differ (because of a different
> encryption key or no key at all).
>
> It is as simple as: if there is no GFP_ZERO anywhere in the memory
> allocation path, then, on AMD, there should be no memset(0).
>
> But your set_memory_decrypted() enforces memset(0) on AMD, always.
>
> I noticed that so far when the guest needs shared memory - it most
> likely wants it zeroed (hence GFP_ZERO) but not always.
>
> For example, when the guest allocates shared memory for SPDM/TDISP
> evidence which comes from the host - the guest does not need to zero
> that shared memory as the guest should be ready for any garbage the
> (malicious) host puts in there.
>
> Makes sense? Thanks,
>

I guess this agrees with what I described in:

https://patch.msgid.link/yq5a4iccjt8z.fsf@kernel.org

-aneesh
