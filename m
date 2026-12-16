Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435973;
	b=pBHz4/HP33W+C6j5PjbvkT3dq2mF7DlbR4q4Qo/ump9CustLvS/lRuJTwqRnu+frPHEX
	 btXJPSYqQ88PuxajCwtyYR4lfYc/ckaKhtr5y4DduHQzARKPw8UbMp3qF2FnxqNQHQ/oR
	 A5pbZ8qZARy/Mapj90E8ehMu67l9GH8X/dTCrjWTyDVGkI/881sgNCuYyWiIxU2fO5ySr
	 9UuNZaoJ3d7s4FS4h2SguC81p0l2qIyUQpdZbFPM1SHsj4bHj050rKW8qs4J8tgPUUZUI
	 /UwPlTuaBvJpEvB5UFt/T3jkAhJ9MtuM5l9VDDzIImvc0HoKZp229xIKG9uQWUeklxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fmE8LCSoP4H2FGWZcuiJ0T2LDtunHSYebFXigajJVz0=;
	b=j/59HIUYCvVSo4V9oXz9KU3gqLHX8CUuJhcqVr8lbdQhresTz0ZrrW7FkvZ/1NQxNBdd
	 Vj8nHjXAd+iy5ElAZYS5rjq3YPoYPdu7VhXJGOTmOzgTacACKsVigcbaBBgCTjDVj0jRD
	 xqYas9L9UR/ucUVQYcWihNGQxjJ7V4p1cgaoY05jePxzW4f9myyo3pXc9IhraVId24U7h
	 Y5pHhTvh44PMNhvGdJYLbzk2F42etkVJEP0mAyc5S/TyfzeSMTyovNohpvsidwXMOchLP
	 WZNWokDzhK8oohoA6PHyNd3lI9s7mtSRskjkP/raxC5NpTSvGsOuHtxzOv+9MLyj1YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdCuE0eM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF678606A321;
	Wed, 16 Dec 2026 15:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wdCuE0eM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281671F00936;
	Wed, 16 Dec 2026 15:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435973;
	bh=fmE8LCSoP4H2FGWZcuiJ0T2LDtunHSYebFXigajJVz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wdCuE0eMW8uiIxRGSF+sXrKJoiMwOwYSiiKjIOLxUbe1LwWCzt0JAehqJJJRnfnay
	 M9vhkClZx3CSaudj7g8LP05pXI18Q5uA6z2XKlcewUL0CgOXq9tJ/mXz1L3laijcnE
	 +BZ+qQBIXkomvhenl7YcbOGqf4j6Ng/0UnLhj6LU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 7.3 0889/1124] KEYS: trusted: Wait for RCU callbacks before module unload
Date: Wed, 16 Dec 2026 15:50:30 +0100
Message-ID: <20261216145405.064582230@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -406,6 +406,7 @@ static void __exit cleanup_trusted(void)
 {
 	if (trusted_key_exit)
 		(*trusted_key_exit)();
+	rcu_barrier();
 }
 
 late_initcall(init_trusted);


