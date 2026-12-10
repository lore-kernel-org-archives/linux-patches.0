Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914082;
	b=SbQY+Yy9ISome9gLJSkd63on4bg1m2q4HaOSQHMS8wX3kxBO50JIXbRj2Ur6g6WlUkWt
	 EPlmcDnlcdIGjILXRCgn0FAJdB2uyrnjwRgJn1SEJEX8CWzh0jHwlGC69PFDuk0jnaECX
	 nXGvnbwTnA7q+BkMan79rs6hsqwnKiGGcWmKFBEaaezGoCcpDW+PJzm2wrgowDfQwiuuG
	 MKYn+McnOc8eJoUKNUCjcq4yfczlSH6Dy6cNxT3p7UE4E63acFLDHHS12od+FgJNAfIUq
	 oy9r5cuK8kuR15WCN1ni0FD+ekk1UvPSstOD0DdhR60gTMUHHIGi1DUCsotL9ju5TQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=frSnHiPbkuQpis+tjVrUudzYyJrRP1uCsFAdB+qJzjQ=;
	b=OFt/0QAsR/NWB7EC2j9cx9BA+4yoR1CmPjzZ5wNaeDr6d4Hl2w23BWJHjmkuQMBTBtjW
	 CHuwrJ6nYOZrvPBsdxA2bVqeRM2RUY4EDE8e76tD3Xrgm9L8+/V9glHHfS+VpwuSTBZor
	 XZxb5nppytjdWSDCQqCzn0DCpC+f8QUpaJe+irNDHI0G4ZtroYclWXuF5B+IwStYQcknL
	 ehlAB62OlxumxwVUmSFABt5cCV2qBTi2vaXCqgmPPfDPAq/KCVd+TIgx7E3eZ+DjXEfD5
	 uK7b+ZUMdEg+PjaFpDtUMU/rjCPiLoKecUv15YVnVOIfLD3UQM2PPmgW/UyQfusGOtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wFZ/HfPG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC27606A33A;
	Thu, 10 Dec 2026 14:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wFZ/HfPG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B16671F00A2C;
	Thu, 10 Dec 2026 14:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914082;
	bh=frSnHiPbkuQpis+tjVrUudzYyJrRP1uCsFAdB+qJzjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wFZ/HfPG4EhTscKI8A+9lHROh4Uf3OIol3x7sDnMbJAxmu4b4o8Pn+KvYto/Visk6
	 qQLG3vZUPzrh+Fnevv1Nvdn9ToD56WCQxxJRNF5Eftovt246PHj06kW5TosBuIPBBy
	 6tmZr3N2Zyi1H4uSfiQwjoJ/uK72F5KnssqulLZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 102/592] mm/memfd: handle GUP pins more reliably when write-sealing
Date: Thu, 10 Dec 2026 14:32:53 +0100
Message-ID: <20261210134034.981041946@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit d369ba5a46c65c54b94c94713ca1fb4ad6a87ebf ]

memfd_wait_for_pins() detects GUP references by comparing a folio's
actual refcount with its expected refcount. As spelled out by
folio_expected_ref_count(), obtaining the expected refcount when there
can be concurrent folio (un)mapping is racy.

So it is possible that a changing folio mapcount can race with our
check for GUP references, and F_SEAL_WRITE might succeed even if there
are some, allowing file contents to be modified after sealing.

For folios with a reliable pincount, detect FOLL_PIN references using
folio_maybe_dma_pinned() before falling back to the refcount comparison.
For small folios without that, the 1024 pinning BIAS makes it very hard
(although not impossible) to misguide the refcount comparison.

This improves FOLL_PIN detection for folios with a pincount. Handling
FOLL_GET and small folios requires a more fundamental change.

Fortunately, most interfaces that allow for GUP'ing such pages use
FOLL_PIN, in particular interfaces using FOLL_LONGTERM. However, we
still have some FOLL_GET leftovers ...

Fixes: 05f65b5c7090 ("shm: wait for pins to be released when sealing")
Cc: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Link: https://patch.msgid.link/20261103-fixes_core_2-v1-1-f332954f1df4@kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memfd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/memfd.c b/mm/memfd.c
index 5ca501e505ea7..5878744f2bd7f 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -31,6 +31,13 @@
 
 static bool memfd_folio_has_extra_refs(struct folio *folio)
 {
+	/*
+	 * Use the precise pincount where available to avoid racy refcount
+	 * comparisons.
+	 */
+	if (folio_has_pincount(folio) && folio_maybe_dma_pinned(folio))
+		return true;
+
 	return folio_ref_count(folio) != folio_expected_ref_count(folio);
 }
 
-- 
2.53.0



