Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869056;
	b=nWfaB7TOzYwK1Zp17ekpfvcei1frtHkIfwnKv2+TjAFZWJiZlF5FmALfNWlzOp0pucHG
	 4xB1hCd5W4d2qiIkd/5JCLFu1XyBHAdHNn44/5Hyjwiff3PCKDXOCIJ8TupdXgL4HOCa7
	 xlrir40MYrj95intmyTxZGiSoCihMNZ6OIJodWJHklyXqxBdFfd9uQEx2f9AWDkw+mkB2
	 U0ZrW+3IFtSbOSYLdpLqbKnlsMpkHc+LHciBBAeRSPbT2PN52/2J0EOZEpiBf/aixzZR4
	 6x9+u37np9mYR/1ZmMaGHSulXhuil0PyL10oRz0vDIgoxXlWgZABdTVvCwedu4Uuh4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h/eQ2iuUUzD7xqvwCrVx1qOiY1zPaPW+eSwUoqOgaZ8=;
	b=KjSAE54nnN9S7N4ZeiGGbHVdEV6zishfEG9vODtFKPbZKp7sPABNMaIbMecbephyh5Yp
	 HwiAIqRh9fS4rjglkVc2Uww75CFlXtMt8iDTNIGD4LdCEY/5K7K7JObp0c+JIq5/C9vFt
	 3BKUg2k9BUgSE3Y71mTk0cdKRyNKJ+9AwzpcQdVymYmg1ExSmJUN7w3xIytbrpmaib1TQ
	 yAPhSiXS21m8OcROUhVvCcJcYyxbfDjVIMjxAYKFfSZW8EkBYxmy9RAgcRQQ6v/nQwwOm
	 35PFqXISYFv6bL5DYOvsgNAS8JYelXHuDZHKvNyYWj+9aR7WRN/iiaG5x60W7DrG4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EJuwXbiq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB1B4606A687;
	Mon, 21 Dec 2026 16:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EJuwXbiq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8131F000D9;
	Mon, 21 Dec 2026 16:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869056;
	bh=h/eQ2iuUUzD7xqvwCrVx1qOiY1zPaPW+eSwUoqOgaZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EJuwXbiqB6wS0erCIPE2lLUIVmsXit+EGoqfmN+Es2MY2/3Ar0kya4DSEaQm8QI87
	 lb73UZmi5TRRvvkhNbTb2RGI+r3ylpBwebre7PkCt2w8EgoyI1Zm39lOXCel+8WROd
	 YFM5BAAso0uoP5wWgpUkI0h6F/fKSc8zAjaFh6FM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 244/359] KVM: s390: ucontrol: Do not mask -ENOMEM when translating
Date: Mon, 21 Dec 2026 16:52:24 +0100
Message-ID: <20261221155111.728567910@linuxfoundation.org>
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

commit c5ec726b736fbf1097b21a54412c90dc2f40e73f upstream.

Do not mask -ENOMEM or any other error when vcpu_ucontrol_translate()
is called. In case of failure, return the error without masking it to
-EREMOTE.

Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/gmap/gmap.c |    5 ++++-
 arch/s390/kvm/s390/s390.c |   10 ++++++----
 2 files changed, 10 insertions(+), 5 deletions(-)

--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -899,7 +899,10 @@ static int gmap_ucas_translate_simple(st
  * This allows ucontrol VMs to use the normal fault resolution path, like
  * normal VMs.
  *
- * Return: %0 in case of success, otherwise %-EREMOTE.
+ * Return:
+ * * %0 in case of success,
+ * * %-ENOMEM if running out of memory,
+ * * otherwise %-EREMOTE.
  */
 int gmap_ucas_translate(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, gpa_t *gaddr)
 {
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -4320,8 +4320,9 @@ static int kvm_s390_fixup_prefix(struct
 	gfn_t gfn;
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn_simple(vcpu, NULL, gfn, true);
@@ -4624,8 +4625,9 @@ static int vcpu_dat_fault_handler(struct
 	};
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	f.gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn(vcpu, NULL, &f);


