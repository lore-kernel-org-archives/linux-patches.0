Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660752;
	b=Yb9ne5VPosoFDY+r/XtE9rIpYmEfZbVTzFmyxdxfXsBWuBL9+/XjDb/sWJVdq98u8eyF
	 m62CpVWudwdZxo3tF1EX8aUoOqIJ5XlE3Agwg2QKMhQVUc9I93QXsAShbshEbI+pc1wWM
	 kepQ19/dSYwjZKb7IPT6UmFFstksLLaURRreugVm0Fzptq7EWuxZLh8e9swiJNNO9iHCn
	 WeWQbdhmQW64lRj7Qbjnts6FLIADplllQn4eE3xBKg9ws1F4DlL6Od4HTzICi8WpXdYC5
	 5+v7FZYfY4AhhoQByeukMGhJcL8NBf/XNfp9JTSk7h5yGGMKDRihbXVsMZFN0gul1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660752;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D0jiM2oWvPznZyhKbml+e7HHXOhACGDSR2eT+XSxwUg=;
	b=b1BavSJKOvYX0gCImSuDWb59poL14Vjb823Jz2O9KS7yoBv4At4QUFrc6phlQV1Qzrpg
	 Uj++pr0xyF4vdAINl74fs49xd91Q5w7UKgAlCtlWjZj64L9RYemW8oJh0KMpRxah49EHK
	 2QHU8La5GOAQMhntCGjUunRwXX15XTLv3Y9UGurAHLb3bLdX1zblc1APU7FCQeyENeKHu
	 gZu8GjWHib3UVmTadadZ97a8YZm/q1fwk+1uV53+xRDMDRRMp5AczSJLc6OGAaUCgVKUO
	 Msb1n14iwZ74luGrxlYGaMKQ9SYZIpyqb9m3A7yvlX49iAQm0eCUTbf7qhNPJ5dBsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bx/vgjjB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF9E606A32D;
	Sat, 19 Dec 2026 06:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bx/vgjjB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2C71F000DA;
	Sat, 19 Dec 2026 06:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660752;
	bh=D0jiM2oWvPznZyhKbml+e7HHXOhACGDSR2eT+XSxwUg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bx/vgjjBjow45ALWMjBSPp3XRG1G8RMeCtiE/7X2+BOMGUaH2yDeKf28UOmM6kX0u
	 ACzwQtC4/6wY4y6aIfqcfGlikNgIjEz6UIgNjeX+mBg6BxNDaj4d1gG8HL0gJlIBaB
	 nyLX5QbQI6sijHMWe9Q2ZLFQqPF8rFXZk8mMXU+5badjGBDAAxCKgK3p6PFB0a8PN6
	 HjSsoC4bXs/Gq0095PSlnkNy+LxxG3lfp7cKcgwoPl7QpH2+K3IaymVAn8ysDF8lBH
	 E+l+//YWaPEK9JwULj0VqD7BiorGup09xV0qAWdLPUeAyGfUiS+l4h7l7tTxpH2gGy
	 JLdQYi3VC4I9A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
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
In-Reply-To: <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <20261217024238.GDayNMHjH8Um-igPVF@fat_crate.local>
 <yq5a4iccjt8z.fsf@kernel.org>
 <20261218184545.GGayV_WW4WhTcAQoC6@fat_crate.local>
Date: Sat, 19 Dec 2026 11:42:16 +0530
Message-ID: <yq5asdztiytb.fsf@kernel.org>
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

Borislav Petkov <bp@alien8.de> writes:

> On Thu, Dec 17, 2026 at 12:20:20PM +0530, Aneesh Kumar K.V wrote:
>> By =E2=80=9CCoCo firmware stack=E2=80=9D, I meant the entity that assist=
s with the
>> private-to-shared conversion.
>
> No entity like that on SEV. Only for some special handling.
>
>> The connection to zeroing is that the contents seen through the shared
>> mapping need not match what the guest wrote through the private mapping.
>
> I get the feeling you're making assumptions without looking at everyone e=
lse
> and imposing some of your rules on them. Stop it already.
>

It is not clear to me whether you are questioning the description of a
=E2=80=9Cfirmware entity=E2=80=9D, or saying that a zero-filled private pag=
e remains
zero-filled after conversion to shared on SEV.

If your feedback is about the comment being too abstract, I agree it can
be more precise. I didn't want to capture all the architecture-specific
conversion details in that code comment. As Dave suggested, I can
capture my understanding of those details in the cover letter.

For SME, IIUC, setting the C-bit selects encrypted access, and clearing
it selects unencrypted access. Reads through the encrypted mapping
decrypt the stored data. Reads through the unencrypted mapping bypass
that decryption.

set_memory_decrypted() clears the C-bit through
__set_memory_enc_pgtable():

cpa.mask_set =3D enc ? pgprot_encrypted(empty) : pgprot_decrypted(empty);
cpa.mask_clr =3D enc ? pgprot_decrypted(empty) : pgprot_encrypted(empty);

I agree changing that attribute does not itself decrypt the existing
contents in place. So if we write zeros through the encrypted mapping, I
don't see how we can expect to read zeros through the unencrypted
mapping afterwards. A caller requiring zero-filled memory needs to
initialize the resulting mapping.

For SEV, my understanding is that the guest C-bit similarly selects
private or shared access(similarly vTOM also select shared or private).
set_memory_decrypted() here first calls amd_enc_status_change_prepare().
That calls snp_set_memory_shared(), which issues the GHCB Page State
Change request. After that completes, __change_page_attr_set_clr()
clears the C-bit in the guest mapping.

I don't see anything in that sequence that guarantees zeros written
through the private mapping remain zeros through the shared mapping.
That is the reason for clearing the memory after conversion when the
allocator is asked to return zero-filled memory.

I am sure you already know all the above details. Hence it is not clear
to me how to interpret your feedback. Are you objecting to the wording
of the comment, or saying that SEV guarantees that zeros written before
conversion remain zeros afterwards?

If SEV provides such a guarantee, can you point me to the specification
or code for it? Is it conditional on a particular mode or conversion
path? That would help me understand what I am missing and how it differs
from the sequence above.


-aneesh
