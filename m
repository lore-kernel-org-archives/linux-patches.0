Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913093;
	b=iCIwArYCumz1fwvhv7FyjJZ+g28/sAbrpYAiX4dS9UdJd22oARxn6omEQbm7eqjbZAhn
	 IBf8BNOeLZ39ewOnKsuQw96h/q8uAhShf1+fbeaX0EXMg+0mcB1zPUDOoA1uQyb8voWZ7
	 8q5WG2FF0hSaBb+SSlRtY/o0WeLwJL6TXNvWZNvKY6N8ckieZBGxQ7JMhZhSLN3BZ9dSj
	 ASf8nd69xznv38Tmdt7fn/v2NFDFVmYjgr0mA6i0mM4GX9ctIMe+svkOMYQZPgsO5rlQ3
	 QGoeWK5x6geASXCOQRYflrAPx4SPuzLVBpcg05FV8hQGRUW3ELdBq3agxcVEBBGBWdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oL8IzFrXMLE9/zZgSZTAnu6zLvpx62xKUgRrJL+DiU=;
	b=FCyKzm8sJ/2MnOB99gnJrVU+IQfSCblur2v8ZFqSLGVzCxq57fMBEgkHHcG4xKMVGFKc
	 BPXXiOHc0u6S3JLpPzzdbR+2KV281FjmoCfXy+6gugnELzFIggYTEbts4nqtbESxbweNb
	 6p6H5NqVHbUYlQaNxJXhMv4jBg2eU+0CRWvfIjQWTHbhO3EI4NopA6fe0F7/oW5rBEuKo
	 I0JoqlaXW3WFEGs1vX1lFePFVvuiPri2pWjSSVYhHe3G1+qrNd2p4ogwdaBPrYy9Ou7lE
	 oZ0WcPxaURdvisQa/B05CjYxEnB2we30KYUbF3+JX3WLpnZVLbSs8Hbf0sYa78WkrFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YSQUHYWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A840606A31A;
	Thu, 10 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YSQUHYWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B081F00936;
	Thu, 10 Dec 2026 14:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913093;
	bh=4oL8IzFrXMLE9/zZgSZTAnu6zLvpx62xKUgRrJL+DiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YSQUHYWxIUO8xOoM4WaPx+C/6K4a2i99dKqhlf7QNohFKQ1JOkt0ntduXjpJUiDos
	 YH7b/9iWtnLugS1lpRiINTFGIwVTq/yRL5EXokeDE/HyVWLDUJQ8x8zEiciXRsWw47
	 PeynEEt9CP5kjIB7/Qu/biow1/8w+OMH8PtJxA5Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 389/588] s390/cert_store: Fix return code handling in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:37:41 +0100
Message-ID: <20261210134041.895444343@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 1be070c4dc6edbfb015e72156fadb49fbaef47b9 ]

Add missing error handling in case key_type_keyring.read() returns an
error.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
[ sashal: Changed the kzalloc_objs() allocation to this tree's kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL) call, since the helper doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 5a411cd5024e4..c18cc1b289630 100644
--- a/arch/s390/kernel/cert_store.c
+++ b/arch/s390/kernel/cert_store.c
@@ -335,15 +335,16 @@ static struct key *get_user_session_keyring(void)
 static int invalidate_keyring_keys(struct key *keyring)
 {
 	unsigned long num_keys, key_index;
-	size_t keyring_payload_len;
+	long keyring_payload_len, rc;
 	key_serial_t *key_array;
 	struct key *current_key;
-	int rc;
 
 	scoped_guard(rwsem_read, &keyring->sem) {
 		keyring_payload_len = key_type_keyring.read(keyring, NULL, 0);
-		num_keys = keyring_payload_len / sizeof(key_serial_t);
+		if (keyring_payload_len <= 0)
+			return keyring_payload_len;
 
+		num_keys = keyring_payload_len / sizeof(key_serial_t);
 		key_array = kcalloc(num_keys, sizeof(key_serial_t), GFP_KERNEL);
 		if (!key_array)
 			return -ENOMEM;
@@ -353,6 +354,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 
 	if (rc != keyring_payload_len) {
 		pr_dbf_msg("Couldn't read keyring payload");
+		rc = rc < 0 ? rc : -EINVAL;
 		goto out;
 	}
 
@@ -367,7 +369,7 @@ static int invalidate_keyring_keys(struct key *keyring)
 		key_put(current_key);
 		rc = key_unlink(keyring, current_key);
 		if (rc) {
-			pr_dbf_msg("Couldn't unlink key %08x: %d", current_key->serial, rc);
+			pr_dbf_msg("Couldn't unlink key %08x: %ld", current_key->serial, rc);
 			break;
 		}
 	}
-- 
2.53.0



