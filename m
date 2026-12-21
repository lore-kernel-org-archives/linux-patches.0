Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869884;
	b=ne/Qkq/zOJmgx10g46DE5mr+3PwvwSF2KLIckfPOJsdddgVP3X8fsOSyveQVRxQFEAZ5
	 zrGHDQLu/AU9UDsc37o/xTJydIiNCfwLfxQXdP3gl4bu5Oef0JEn9SV0/gpoB/eqPQ21j
	 qv3g/R7c5c5TIaFjwwyizAEOAZ5b+qsX7KKLsd5xIdci3+sFhbQ6kgLqoYsjqJRv6sUMj
	 paWIuwRwulHOfFgzdLtA8ufmIovmJTwW84Osid761EIfEQbJBE1ArNzDiPcKB2HbjFpKi
	 FLK9wZKeJSCw8JFFYqJPPAkBHESKYrV2RDnxePZWN7Tu5hDEUhZG44N8HJG6N+bi2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GM5YK5vFRD7yhm/tdKZkcjM3dj6z30oYboBj5VmJMDs=;
	b=HQ5JPJ/r1GPe262LollMdTW3uCyel4nsAENtlbW3x/12RmKuCvbFUkD0IWB1JJlrBk2t
	 hyHYuAzE1N5sYPuxMyvylngJmYo9pvPdbr+y9jw3kf1f5FeOlgjp7dkxh0DChpiwmc2dJ
	 PRwXLqFYfGO4vaJtko1v/Lbk7p3+1giO9EZa/oZ5U2MvtUgLllaHB/t2RB+9OiMwnHWxG
	 mzcv8+2vD95ZlehiHK1hxSjneb14AWEEe5Lm/eluQl8VZ72lMnunU+A75VYAk1Kn+d5mQ
	 5m6nALRvOdzwwg1cGcD/T4dwWCtiwR40V2OwRVxWqwF3l+XB5NqG4V7cWtyM4oW2n4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZTluUsip;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1B8606A69E;
	Mon, 21 Dec 2026 16:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZTluUsip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BDF71F000DB;
	Mon, 21 Dec 2026 16:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869884;
	bh=GM5YK5vFRD7yhm/tdKZkcjM3dj6z30oYboBj5VmJMDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZTluUsipd5amBTVTSgiKQuWseT4NHgF5Mh5YBAVsWWmToLlJ+Xp8xoDhjZXIjO8al
	 TN8u8/qiLk9RQzkshVeHGj++Fu5uy6+sCw08U30gasJkpGZ27FnSVIYenqSa5EyKK+
	 rJ95fWTexaehxk55l0KQZ/T88PVFiHpAb+egijWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan@pereq.eu>,
	Leonardo Bras <leo.bras@arm.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH 6.18 213/336] KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size
Date: Mon, 21 Dec 2026 16:52:34 +0100
Message-ID: <20261221155108.327746023@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Marc Zyngier <maz@kernel.org>

commit 8980b5ce58246e7663ac73f1ae73492da1b6d554 upstream.

Should a guest be slightly foolish and submit a S2 TLBI with a TTL hint
that describe a base granule size smaller than the host's page size,
we take the resulting size at face value and feed it to the S2 unmapping
code. Which legitimately screams about something not being page-aligned.

The architecture allows us to drop the TLBI on the floor, as we don't
support a S2 granule size smaller than the host's page size. But it turns
out that doing so is proving pretty hard (we call compute_tlb_inval_range
from a number of places, none of which is amenable to an early out).

Instead, detect the annoying case, and pretend that we don't have a TTL
hint at all, leaving the size upgrade mechanism to take place and use
the largest possible size for the guest's S2 granule size.

This will still allow nonsensical stuff to get through, such as a 4kB
level 2 (aka 2MB) from a guest with a 64kB S2 base granule size running
on a 16kB page size host, but that's not worse than doing nothing, and
the host code won't get shouty.

Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/r/20261123-inval_range-v1-1-815e15797089@pereq.eu
Fixes: d1de1576dc21 ("KVM: arm64: nv: Handle FEAT_TTL hinted TLB operations")
Cc: stable@vger.kernel.org
Reviewed-by: Leonardo Bras <leo.bras@arm.com>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
Tested-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261123182312.4842-1-maz@kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/kvm/nested.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -577,6 +577,13 @@ unsigned long compute_tlb_inval_range(st
 	 */
 	max_size = __ttl_to_size(ttl);
 
+	/*
+	 * IMPDEF behaviour: treat subpage TTL-annotated TLBI as the largest
+	 * possible invalidation. Don't try this at home, kids!
+	 */
+	if (max_size < PAGE_SIZE)
+		max_size = 0;
+
 	if (!max_size) {
 		/* Compute the maximum extent of the invalidation */
 		switch (mmu->tlb_vtcr & VTCR_EL2_TG0_MASK) {


