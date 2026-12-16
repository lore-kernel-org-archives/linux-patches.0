Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442077;
	b=VemWc3Mh/orfZ2ToZrjBKwPuaLms+MpDJtuGg+/FvgMd6FvDUkLgiKLr5+hv0H7YOJVd
	 Rd8T+MrNzTf86LUu+kCnTIqe2N8wIZ+oHTj/WyIcelwhMbAmToGK5HNI7kZwmF9fbs9uO
	 sISNh1Q87tmtkJaOXaWR4mp9zFY7ItftqlRwZdtdcnxeYeyvc+QWz48WgMSGAbhfVNov8
	 HYcQT9S45IEca7amaFeXOjngDowqj4D8O7qURhU5L02vV3MXmPd3nLMxCAIluiXot0g3+
	 e2ssxqk6cedqO0DvOE4nU1kc/8rHJEI4tyAZtMyA5JqrpumhyLbnVEZzmx/33CXmZpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xc9JFaKHwlz0Fr8CjaJJDRXhwTZOejJdlWH3sSfglKk=;
	b=xMxmkvZiUWCtxI+G32GP0EEszzQA/uYAyjNyer0ne65VpQTPblXt7BfT0ZDxqhG0w4ny
	 CvbkTyknoyspf5QxsEeMGSeeu/R+s4muKpw+rtM67kYQ/ZxK0BdBa2pmr2vE/w/ogT5nK
	 3b1HarU+60b4MJujt7HemGEL0ksrzwZreIjPV3q8MF3DPsgzcQqof0yLLaox5wC9eqGqJ
	 cAAtayTqXDT7jH2e7C8RcCj+Rr6k9s+oKR+RGdTAOKS1/euF8qlYzh/NTRqxptx9xXbBR
	 CrP4NfBoebGxQI8/gTtgsRa1zHo8GZ87DWFHcT+hxSESG2d8r7ieNXg4rrKXAxR26Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZKtkVwk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A74F606A31D;
	Wed, 16 Dec 2026 17:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZKtkVwk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8DC1F00936;
	Wed, 16 Dec 2026 17:27:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442076;
	bh=xc9JFaKHwlz0Fr8CjaJJDRXhwTZOejJdlWH3sSfglKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZKtkVwk8kxbRJIeGBRbKGbrVHpDjdA7C+70YcwEpTFcsaebQUgMQZmyTMboQMOIT
	 uqqQJpsbzEaknvwXlimbTsmV11Y/tqQdZkCeuQawAhmqgJVFHXQejs7gga1F5EHHsu
	 KQjVND3iiGHfWb/yC/MCMnXNey2PjOY4lRoFhnRw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.12 652/747] KEYS: trusted: Wait for RCU callbacks before module unload
Date: Wed, 16 Dec 2026 15:52:02 +0100
Message-ID: <20261216145323.030341461@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit aa9e16503df947958b35b5d163d5ff28ac48c6ca upstream.

trusted_update() frees the old payload with call_rcu(), and the
callback, trusted_rcu_free(), is part of trusted.ko. cleanup_trusted()
calls the trust source's exit callback, which unregisters the key type,
but nothing waits for callbacks that are already queued, so the module
can be freed while a trusted_rcu_free() callback is still pending.

Add an rcu_barrier() after the exit callback. As for encrypted keys, no
new callback can be queued once unregister_key_type() has returned. If
no trust source was found, the key type was never registered and
trusted_key_exit is NULL; the barrier is then harmless.

Tested in QEMU (x86_64, TCG) without a trust source, so only the
trusted_key_exit == NULL case ran: trusted.ko loads and unloads cleanly
with this patch (5 runs). The trusted_update() path itself was not run,
because no TPM was available.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: d00a1c72f7f4 ("keys: add new trusted key-type")
Link: https://lore.kernel.org/all/20261126023538.4160950-1-zhenwenliang@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261126200103.2806716-2-zhenwenliang@google.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/trusted-keys/trusted_core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/security/keys/trusted-keys/trusted_core.c
+++ b/security/keys/trusted-keys/trusted_core.c
@@ -395,6 +395,7 @@ static void __exit cleanup_trusted(void)
 {
 	if (trusted_key_exit)
 		(*trusted_key_exit)();
+	rcu_barrier();
 }
 
 late_initcall(init_trusted);


