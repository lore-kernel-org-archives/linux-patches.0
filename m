Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869029;
	b=JdXNzEL/QGIuT5bcFab7fYJAozh5nR4YfUA+ikK7YVYzcNy1JnAixNIUzfSMhnZfAdoj
	 +q3/jSCSDAtp4ZjG015t23Q6Wnb4ZZ+nbWORN4klLrw4FIDOm8Mtk8+gQPPlfSiedraIy
	 7VR6waW5P9ofHCnrYBDVssJtw6EStmHf15HXgUhLLFwuiT4jN9cCehzQTrlAGRetKd+rF
	 su+PMWu5w3npmYtv+0NZ2yMe14jcpFXNJMTwZFP5F8eyozT+ZGkfsixjSSrgNTcDXaBs0
	 boTGsQeRSAHehMM+MFzOV7KDIIhU7HzAKx0/3G3j6R6jsYGczTkjaw/9plTApHosEMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dlcnu9mUQgkwxFHIyEKPvygw0+pV2YgGisKv0EXkuW8=;
	b=XV1P85+mm2Vt99x2TnY2thscm1ts6MGgc2i4XpZltYIpd/l90XPqazbL1I4BU7AP7fKi
	 ERaAnQPeAuAw1QQ3waKQVdXN9XeTVGVIKcmRSxz5NNdzgevQTmKzy9TSzypCzUa0yrmEF
	 uvBe4U+wT+q6qdtnuTTor+XKaWb5h9ma2BCRa4ij+WbF5c3IaEFcK8MCQrEmbmn4XceNX
	 9hzKgaNK5IW8sKoorlKWIwGzCwTE7ldY8FSPLEb2jelTpY815GG9SC6cgIb7Bd8eNmOoK
	 6mw+296G+rZovrCoxdCk3mw2yG2YPt1mD2KsKLSM2E0Q18621iX0oqLNY94KDqukV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VOOJHh7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384C4606A31A;
	Mon, 21 Dec 2026 16:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VOOJHh7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51C0C1F000DA;
	Mon, 21 Dec 2026 16:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869028;
	bh=dlcnu9mUQgkwxFHIyEKPvygw0+pV2YgGisKv0EXkuW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VOOJHh7wnyp8RtFm5AReGJ833afgXLZ0HFCFo+2OTzflvhmDG+1VIknqjejl29wbN
	 HT7FI52YAX0ZgeCastyLDyLbox0EgZSnzmMp2qe52qsaEdik9TwJ9S1sJwwv00HFz3
	 cLL3yN3vy/JJGit6ivG8YkGpogdpsFo5aDgeaGb4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>
Subject: [PATCH 7.3 234/359] KVM: s390: Fix minor UB issue
Date: Mon, 21 Dec 2026 16:52:14 +0100
Message-ID: <20261221155111.494722184@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

commit ea2f5426b49f8b8b61bdd4e39e903ef61219f19d upstream.

Since state->bits is an array of u8, the value gets promoted to
(signed) int when performing the shift, which might shift things into
the sign bit, which in turn is UB.

Fix by casting to unsigned long.

Fixes: 7b368470e1a4 ("KVM: s390: KVM page table management functions: CMMA")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/dat.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -1302,7 +1302,7 @@ static long __dat_set_cmma_pte(union pte
 	struct dat_set_cmma_state *state = walk->priv;
 	union pgste pgste, tmp;
 
-	tmp.val = (state->bits[gfn - walk->start] << 24) & state->mask;
+	tmp.val = ((unsigned long)state->bits[gfn - walk->start] << 24) & state->mask;
 
 	pgste = pgste_get_lock(ptep);
 	pgste.usage = tmp.usage;


