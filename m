Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911711;
	b=E125ZvpBwIBq5/DbGSLpd6pdlT6SoaFll2iCUe1JV7Hql2fe68yCyDv51maWcfELfhGn
	 d6JWSpb1sMIlVh2Ec9vbJ34Ts2qxjDkoygmB3VhAX3FjS0rQAukAPxI0xquOkWpV9ydoP
	 8n/+SFOEAWng2aqfucEW/3lgMr8UcLraXUSm88TRA2CG11YigqaOedkiOE2trVJ3rlTYt
	 GOEUTrBqbg0My4/hpznTyEPrmROCdxY3WAM4uX7yh0boTo/28ZkDgVtmm6Q0sg9p5jRWs
	 ln0mQg7oOHmuveAiiBAHwp2hsVGooZwsHAwqWhkoIoQfveTgyjVY/JYzdue/YD7WHSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KXKazfqhhiml8J9YPvHwzTSu/tKyicfJkjNVKXDrHVE=;
	b=c9SUxKUolVyx/tiVVaQM/5KK0De99LUh1dkZ6gKjGhqs8csedQjKLlqs2vpQTjWT5X9x
	 ykk7Nm+XFeOnZ8OYUDH8Ra01XBjrN4yxzvVJmWL0PmeLthpz8MgML6JRmW705CzDhJd4T
	 FelFnm42dj85WUa/iHe10Yk/H+jv4i0Fwd4stsIGz4aArCbUpaKxE57LOYekOGour1al1
	 aNID5aS27oEudiSCx0L+sZ8tFwPvM3xZIWhaOz7O1z2rfTTNZui6XIxf454n530+wH9as
	 E0FfP6nXpHFv6+6oWqsfKCXY/y6zJfMzivarIKyvjOtIivseKvTdE/9iaF7cUqa1btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0nipVWnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900FD606A339;
	Thu, 10 Dec 2026 14:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0nipVWnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBC421F0092B;
	Thu, 10 Dec 2026 14:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911711;
	bh=KXKazfqhhiml8J9YPvHwzTSu/tKyicfJkjNVKXDrHVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0nipVWnXTQ747Wf+lslW1N91o9wgsYxKUPzFRQKOA//dqCaVMJVMZoVCnT2j4LTJc
	 Pak084MqXaEZDJEBIje3t0/UqGr66O53ozyDAK+HzSsnPqpzIXGxGufk0a8SvuYJix
	 cU+5D7bbDeHc2a7c/bjp8bKBdTzkk1MCeHzwXqdc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jim Mattson <jmattson@google.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 019/588] x86/fpu: Bail early from guest XFD update if XFD isnt supported
Date: Thu, 10 Dec 2026 14:31:31 +0100
Message-ID: <20261210134032.496437854@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 9badb21e5a5bc..023f0f8da527b 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -320,6 +320,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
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



