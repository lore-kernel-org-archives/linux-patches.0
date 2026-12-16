Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439593;
	b=c11hoQkDk0QwIBvmL196jpTBr9JbUiLJTknvfNPMFsS9bdz58LMB6C6BSryGLzY7xzFT
	 OkFGpId4VRpRD9sE9UuURAYZ2mySjn8Mhh3+X75Yr4I6LWECwxeRqlzkjOzmGAnLguSuh
	 IV70+tlNlez92Dmf55FcWnPsQwX4SUYdPU+I1UoJ57VFVYNP8LBkqehCNYMohE2yYxuTm
	 2OSKY9vgQsnlPO13erlisEbTLjPf5ATRviiethJ4SEhTJR71hB+L9JaWWpax/CXIvS2ru
	 m7WIko6ADyWTEzks+JowxWjSFuqlk/O8X4V2fsNkO6l3ZEwlRn6/8xSfJADkdjaPgsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYAMsewjo1NoqD7oCpAnQyHrFH9fwFaN/4ojGcnq4vY=;
	b=Zh9a5qhwWOrQS71iE9RapxqLyQTd7QXIviyC0z9ZvKdwSZ4w5tbDeyxQrL5Nj7Eu/x8q
	 ZeImSTs94sF8I1Eu76xSUmmDUN2NF0g0cPBB4flfH0cO1ghm28vm2f31jUhcd9tpAyHf+
	 hgtssNhAgGNYDMEbTxSFAdAU6o/Air8I2P0jun+gCr56q22uBoXWVYu2ReXqwWqcN2TZD
	 DYTUWOP9uqFQyfxPowp07XIvAA1gFgYbzUWrJ6Xi5aztHXyH+EjeeDQaj2Siu9ri57EYo
	 tU43tTkE8meN6RXCYqE5QNtOzIbA2g/xpht3vmrp9R3YcgtHDPqT1CeN9LKAymuBy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="drKtu/Oc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62EC4606A31D;
	Wed, 16 Dec 2026 16:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=drKtu/Oc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FB181F01562;
	Wed, 16 Dec 2026 16:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439593;
	bh=nYAMsewjo1NoqD7oCpAnQyHrFH9fwFaN/4ojGcnq4vY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=drKtu/OcUQ6jCQNow9JzmQizAI8t+p3I+xIiUAEtHH8/isI/ajZvuyIxswdETT6GT
	 jffnJa3tcsH1Qnr5GQCNCkBsEIQKaDTV4q67qSMlKxZId4eUkyJyc1IWPN2g2OdmMH
	 CjNTxqEkZlEF09iGkOHhrdtCx7UPbLwAz1Gb6Sho=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Subject: [PATCH 6.18 751/986] KEYS: encrypted: Wait for RCU callbacks before module unload
Date: Wed, 16 Dec 2026 15:50:10 +0100
Message-ID: <20261216145346.916852187@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

commit 745776f37a149cbded01f22b0416d8e63e42302f upstream.

encrypted_update() frees the old payload with call_rcu(), and the
callback, encrypted_rcu_free(), is part of encrypted-keys.ko.
cleanup_encrypted() only calls unregister_key_type(), which does not
wait for callbacks that are already queued. If the module is removed
shortly after a KEYCTL_UPDATE, the RCU core later calls
encrypted_rcu_free() in freed module memory.

No new callback can be queued once unregister_key_type() has returned:
key_create_or_update() holds key_types_sem across __key_update(),
key_update() checks key->type->update with key->sem held, and the
garbage collector switches every remaining key of the type to
key_type_dead under key->sem before unregister_key_type() returns. An
rcu_barrier() at that point therefore waits for all pending
encrypted_rcu_free() callbacks, as Documentation/RCU/rcubarrier.rst
describes for modules that use call_rcu().

Tested in QEMU (x86_64, TCG) on mainline (7.4-rc4+) with KASAN,
ENCRYPTED_KEYS=m and CONFIG_RCU_LAZY=y, so that callbacks are deferred:
add an encrypted key, update it 20 times, then call delete_module()
right away. Without this patch, the rcuop kthread hit int3 at
encrypted_rcu_free+0x1 in the freed module text in 5 of 5 runs. With
it, 5 of 5 runs were clean, and the unload took about 30 ms longer.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 7e70cb497850 ("keys: add new key-type encrypted")
Link: https://lore.kernel.org/all/20261126023538.4160950-1-zhenwenliang@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Link: https://lore.kernel.org/r/20261126200103.2806716-1-zhenwenliang@google.com
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/keys/encrypted-keys/encrypted.c |    1 +
 1 file changed, 1 insertion(+)

--- a/security/keys/encrypted-keys/encrypted.c
+++ b/security/keys/encrypted-keys/encrypted.c
@@ -1000,6 +1000,7 @@ static int __init init_encrypted(void)
 static void __exit cleanup_encrypted(void)
 {
 	unregister_key_type(&key_type_encrypted);
+	rcu_barrier();
 }
 
 late_initcall(init_encrypted);


