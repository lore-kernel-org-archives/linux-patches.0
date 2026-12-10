Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910169;
	b=tIfBB35baeSNjy4Uf2ni2OWTJdZ5bYzEgbCxfqqyY4Ewge4xDPZLn6AIkASeYFL2mf+5
	 Ev+HN4GH1GUM+ojwgqyvD7OaTX5aRGRtaQE7sxsp38blufGS0vg51oBLtNqlyuOxSK+28
	 4b6kboDzmqRx7v7XV70bR36sXGy/8AxUTgj0stjclkZ4cf+/exZscNbDpl04auTQ1Br7V
	 9ensdn9bArxeHq7HOoteODK4UDZ7nDoKaO7n4EhkNCy9tt5fuMkDpVDcST/REKChvIhCl
	 Kl2dNdiDgdgwt967dTFefhsqQsM+MsUhmIslVPcmlJXEK7WCLx0F4RpJrbMtyCs0Wlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EUpAFrQwsuDDnVGAM50tC9FIoQqNYXcSmPf4uVEYDiY=;
	b=vtrIj8dOuKsaDciJiViIdGKVrIoTilcuH5QSwpv/YAMIrSi41IgV9f3dB1iU7i9BjdTk
	 0Ti1SdIESw5oiws52i5m57cddXUC9b8EPXi7S9UuKoCJjQmoGyoCnUG0IoWqs1Qj1xk6E
	 tTqrqvYl1yFSAYixVct4fi2xo00g5awM5kevCfywPyyW5fR0ncz/oR8BkwFLoPtPldun9
	 xWZcO6FJNtKXug8a9Wk2r/pyICOlWiDT2DHgZjradhant6fpRQf+TKLoVCTO5HIUIDvBf
	 R0raGeL8RYgC04fm3Spxsjt8vuhULa8ICYSN2+TbG4LfbNqd5ddRyDkOAaRuMSK6i9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EcPN5E8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB82606A327;
	Thu, 10 Dec 2026 13:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EcPN5E8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D94B1F00936;
	Thu, 10 Dec 2026 13:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910168;
	bh=EUpAFrQwsuDDnVGAM50tC9FIoQqNYXcSmPf4uVEYDiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EcPN5E8/wrBkHvcHM6LjSbzlNSPzgIXC5cdFXIhbmRk1+lbDvhrPEOm9bzAcTNe6z
	 kgprEPG1y17B/hLJMcvvCTRx+o9V2rBpmz3gY9s/a6+gwx7HW627Humz/R0lF0rhSp
	 8WzloqmzzXr/b/IwtH19jh2X7y3wH5NZPUuMdung=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 018/509] x86/fpu: Bail early from guest XFD update if XFD isnt supported
Date: Thu, 10 Dec 2026 14:32:45 +0100
Message-ID: <20261210134023.746715872@linuxfoundation.org>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 389bafa29e91827ee95127c40893e64295e4499f ]

As is, KVM allows userspace to set guest XFD to 0 even if XFD isn't
supported; KVM unarguably shouldn't try to update guest XFD when the
kernel doesn't support XFD/XSAVE, but fixing that flaw could potentially
impact KVM's uABI.  Thus, ignore KVM-requested guest XFD updates if the
kernel doesn't support XFD.

The current code is subtly fine and does not corrupt guest_fpu->fpstate
by interpreting it as an xstate structure; xsave.header.xfeatures is
modified if and only if xfd != 0, which KVM does reject.  Still, it's
more defensive to return early and WARN if XFD is not set to 0.

Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119001506.64568-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index d1aeecd57f5ed..c2eeca6261dae 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -321,6 +321,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 {
 	struct fpstate *fpstate = guest_fpu->fpstate;
 
+	if (!cpu_feature_enabled(X86_FEATURE_XFD)) {
+		WARN_ON_ONCE(xfd);
+		return;
+	}
+
 	fpregs_lock();
 
 	/*
-- 
2.53.0



