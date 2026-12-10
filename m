Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911211;
	b=ltVls7Cy5+IvSer3TvwMojIXQuqa7+bjSFYH9A1VmgakS/mDfaIRPMZ/xH8UIK/5egRK
	 JxKt++fun2xdTTulwsHAk0ubFvC1E/iK2p/lLre/40rwlymeJJWp8yHHPwC50yJ8oTX4e
	 jfsPUHF16BbcV9fXSRKrHNBQuOBxvYrQ8AYg9W0YCO8JUEBRy3L2K74k/VSmzthfzkmfD
	 bTywlcOmxfUWMgWJJTYIbmTz49/QRxyJwdFZayO3/G4aBvtKK7GZK2jL2EvOK4LnYMxRZ
	 AtPZb0evLNUZt7HLIVPyTbUHGFAB6jD4ZloSiWEHO0fnJxdYeR+wZmYTKPS6s0tMHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s7DMUyCv4bXCJY3YhGkrfwnB3sUH+DBjBy7SJMvK4c0=;
	b=Ye+FpuavbbChlev9bzthxUFwrUntGdn5HAfYIgcJndqydIlzBvU8/jFQH37FpnmNPYrM
	 8i/scay/dk6CYLagbG2PqpswPuBxDjv27kp4MTsi6AF9S+oJoROL/F5I4zSU2RVfqzTtH
	 dIGcqPjtwqyrWBPCq/mdvySRCAR0qmm0BXLyOHVd68Dz7rFmyxBl0Ve89pjrwndwSiQpv
	 oDUhpg7pJ+JXXG1B6PvGSyDaA2LaUHNlzyVJRlHctXO37c28WKRBYUQy5b9ajU/ko9l2Z
	 gWYBorYZscgqt7/9Cg6AjgojZvR32BxzCEtJqXonK/gJdlWb33I2sovUvGsNiesVWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QcoHAIEM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF2E606A6A1;
	Thu, 10 Dec 2026 14:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QcoHAIEM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643411F00A10;
	Thu, 10 Dec 2026 14:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911211;
	bh=s7DMUyCv4bXCJY3YhGkrfwnB3sUH+DBjBy7SJMvK4c0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QcoHAIEMxs9uIWvoJ+1/J6eR2H3qP4uiXEVotLih/NP32qafpaICxYHzbsEl8SPOL
	 Pq7w0Ig/FJKAOlpg7iN9RbaCYOssDnWnPg1xoRE3P+fPve6jR7May1Fk0wPPhDfQ8t
	 mXV/AwZ9MHCaMzM5yGNnoQp2y2bjReH8Yok7I/gM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yvan Janssens <yvanj@cyber.gent>,
	Janosch Frank <frankja@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: [PATCH 7.3 385/509] KVM: s390: vsie: Rewind the PSW of ESA mode guests in the right format
Date: Thu, 10 Dec 2026 14:38:52 +0100
Message-ID: <20261210134033.561310345@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Yvan Janssens <yvanj@cyber.gent>

commit d3b0c4110059343eec3ec32468c085f4d8863c58 upstream.

ESA-mode guests in vsie have existed since commit b0ad874d9852 ("KVM:
s390: vsie: Allow non-zarch guests"); they use the 8-byte short PSW -
the mask and instruction address share one doubleword.

vsie's PSW rewind originally still changed the second doubleword, which
is unused in ESA mode, so the instruction is skipped instead of
repeated. One visible effect is that the first STFLE after entering SIE
does nothing in a nested guest.

This patch adds a vsie-specific rewind function that handles both
formats; no short-PSW type is introduced - for ESA guests mask and
address are written into the mask field.

Fixes: b0ad874d9852 ("KVM: s390: vsie: Allow non-zarch guests")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Yvan Janssens <yvanj@cyber.gent>
Reviewed-by: Janosch Frank <frankja@linux.ibm.com>
Reviewed-by: Christian Borntraeger <borntraeger@linux.ibm.com>
[frankja@de.ibm.com: Changed commit message as suggested by Christian]
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/kvm/s390/vsie.c |   18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -987,6 +987,20 @@ static inline void clear_vsie_icpt(struc
 	vsie_page->scb_s.icptcode = 0;
 }
 
+static void vsie_rewind_psw(struct kvm_s390_sie_block *scb, int ilen)
+{
+	u64 addr_mask;
+
+	if (atomic_read(&scb->cpuflags) & CPUSTAT_ZARCH) {
+		scb->gpsw.addr = __rewind_psw(scb->gpsw, ilen);
+		return;
+	}
+	/* ESA short PSW: mask and address both live in gpsw.mask */
+	addr_mask = scb->gpsw.mask & PSW32_ADDR_AMODE ? PSW32_ADDR_INSN : 0x00ffffffUL;
+	scb->gpsw.mask = (scb->gpsw.mask & ~PSW32_ADDR_INSN) |
+			 ((scb->gpsw.mask - ilen) & addr_mask);
+}
+
 /* rewind the psw and clear the vsie icpt, so we can retry execution */
 static void retry_vsie_icpt(struct vsie_page *vsie_page)
 {
@@ -999,7 +1013,7 @@ static void retry_vsie_icpt(struct vsie_
 		if (!ilen)
 			ilen = 4;
 	}
-	scb_s->gpsw.addr = __rewind_psw(scb_s->gpsw, ilen);
+	vsie_rewind_psw(scb_s, ilen);
 	clear_vsie_icpt(vsie_page);
 }
 
@@ -1452,7 +1466,7 @@ static int vsie_run(struct kvm_vcpu *vcp
 		scb_s->icptcode = ICPT_PROGI;
 		scb_s->iprcc = PGM_ADDRESSING;
 		scb_s->pgmilc = 4;
-		scb_s->gpsw.addr = __rewind_psw(scb_s->gpsw, 4);
+		vsie_rewind_psw(scb_s, 4);
 		rc = 1;
 	}
 	return rc;


