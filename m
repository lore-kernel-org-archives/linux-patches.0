Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913497;
	b=gahgrhJiPAo8v7QYEPJeBI8rBOjz6cPzFsx5ygC6ZnTuuvXSdYZnksgaHrwJa64HRoSu
	 Vtv0kQpsAn5lQq9cTdVsVNXDEXDeQhm34BNH6iOxPIv6xiLwU6MFhvVtyrwlpPld3qMP1
	 N/s7sLr8v8InYK1ZI1vqFV3VA412vvaFIcHdEseg5vwX2o18popAhpbS68HzNeR+dTToe
	 SYhdOEz2VkMnTfWPXV+YBkdJ92HTQyINkKJkBI0q/0fQjhbKuttLC1OTqvCzAKzeyf7Sn
	 YQJNHVSoMVw/3ycue5qmZkGT5YcELmyEPn6Orxvoj73S6J2V8oA0tl9+R1q84axlmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=USM6SKnxEWi4z9IVZgQPcamnHw7xlNOvcHC3WDWj/V8=;
	b=UWKy0Ct3Do6hjY3Gbz6rg4rRysZDA2oIBm0ruJhn0AtpNE75DE7qJfaQX7xhESgWJ6Dy
	 d84YthMogPayvjuGct4ojsixroRZ19DQHVG2DqSMrk9SkMbXPuSUkQmxcGd6Jc4vu6wW8
	 urlGop8DDjX8igfTiPn4ubFb1PfZzjgScfHwmIX3XbN7pJi/+xlybL1iVzOuLkMZLvoZo
	 6gUObiqNcTSp3FKKkt1X1b0WjNUStZ0OXlZOKNoLpHlIplVBNSSuxmWu+jedjoFSjhDtj
	 n+9VYW1bLggOAlLPrQ/wnB8vjUZpxopmQSkd8Kj8i8JiJvq5WGgbywQBv1z+ExQklPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zzeiAcRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D74B606A331;
	Thu, 10 Dec 2026 14:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zzeiAcRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 548D01F00A06;
	Thu, 10 Dec 2026 14:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913496;
	bh=USM6SKnxEWi4z9IVZgQPcamnHw7xlNOvcHC3WDWj/V8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zzeiAcRe5vOoLSwNwCjWCa2CwVANhRAcdzFOpypeMk1bB68RQNQHIHToM7J+pIl39
	 tWP+F3Wg82Pyi5x+h0WWEH17ZJv0I3xCVvxHVCJVlIVIdGQiZTB0f1S/uTeATmBnyJ
	 yru6Y3ThVCpJGlJ2Ket7ysAm/st+cwDF2X/nay2s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 479/588] bonding: fix the program leak when XDP is replaced
Date: Thu, 10 Dec 2026 14:39:11 +0100
Message-ID: <20261210134044.105315716@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

commit 184b5ddf82d45d6f75cc83719a2e453392512bd2 upstream.

We need to release the reference on the old BPF prog, whether
we are going to no-prog, or replacing the prog with another.

Spotted by AI while running tests for the propagation series
(leaked programs were accumulating). Selftest will come in
the net-next series to avoid conflicts.

Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
Fixes: 6d5f1ef83868 ("bonding: Fix negative jump label count on nested bonding")
Acked-by: Daniel Borkmann <daniel@iogearbox.net>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261001012639.298690-1-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/bonding/bond_main.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -5749,12 +5749,12 @@ static int bond_xdp_set(struct net_devic
 			bpf_prog_inc(prog);
 	}
 
-	if (prog) {
+	if (prog && !old_prog)
 		static_branch_inc(&bpf_master_redirect_enabled_key);
-	} else if (old_prog) {
-		bpf_prog_put(old_prog);
+	else if (!prog && old_prog)
 		static_branch_dec(&bpf_master_redirect_enabled_key);
-	}
+	if (old_prog)
+		bpf_prog_put(old_prog);
 
 	return 0;
 


