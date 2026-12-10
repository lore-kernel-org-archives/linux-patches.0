Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913772;
	b=RRF2jptt9c58078QFUNdBLv62nVpmSfnoL7JE9XkqxHcKzgnEpdPIXBOwwqUcp1Jl4LM
	 g3znAJfOddejJwv3CIMZn+cwk186JNjGZCtQHqAwm4Jb4uCH/y5VyUExrtk31NpSkkZND
	 UPK4Y6j7wE72ZK60rn4qKpRhGnEez5ZsGXxpwbqLuCFIVI2RJ9QPMPnCrjFSJq/w2OlXP
	 QcBaXJCwqayEekhK2vsgPXZT8Z4Fe6fPUdqFZIklW0U847exPuPs61cn/ehp2aElfyrJs
	 nGBrbRlIsdlDU2FQe1qoLL6KNk4x07oICq+W0uzganYxp593wciaWANX/gMj4y7xBZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jh6/MjLZmqsFVu9f9Hl89IPkHIcE+XbDjc5myxFiIZ4=;
	b=nWZMxoZ0cM24HKfd3BZ8VL9d1ywK4rDj+UOwmFsXaTiO75556Dp/uz+q9U3Lzx2mUdgs
	 g++QtmA3hcAPcf9Dw4BSUYV1fYS8u7kwqkgW5TWC1hOdoE181g4RKtRg6KTqFqRGOSCj5
	 BYUTQSeGCOZbzqPTsMGeHS18IiCDcc0ZAdOKakA/CbI1XqPhIRrKpcFzGjgCdGbHjQE64
	 H2pFsnj1cPBqxrt8AYysU+JHYc3VMJoDk/YlzxwhnZ/m9dS/vz85qDTuEU8zklFX3LHnx
	 T4lrC3ja9ZE9UswCIgPDL44/nAmp/LSmu6DVaq05mXfDZKG8X5/VW7LtBuUH3W+Aw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZaCGJ9+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C471606A31A;
	Thu, 10 Dec 2026 14:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZaCGJ9+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F37D1F0092B;
	Thu, 10 Dec 2026 14:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913772;
	bh=jh6/MjLZmqsFVu9f9Hl89IPkHIcE+XbDjc5myxFiIZ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZaCGJ9+K+YqcYiCiX06bJ4uq5vf1Rx8j0qVQwuJiFR2bjR47EalUOd3cuPvCYRTuw
	 knM2VYGE0ms/H8CwR91FjNQJw/mq0IR7UPREXRB/ewNeAa/VNk7BdDpJwfpg7NbE4r
	 5m+rZB63+u3Re9NiI3UqLggPC8QXFaZmDi/n7aR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 031/592] x86/fpu: Bail early from guest XFD update if XFD isnt supported
Date: Thu, 10 Dec 2026 14:31:42 +0100
Message-ID: <20261210134033.106737342@linuxfoundation.org>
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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 7526b16887dcf..b8828bde39e93 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -296,6 +296,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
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



