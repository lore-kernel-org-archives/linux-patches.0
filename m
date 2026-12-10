Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914878;
	b=ZjCeGJJUtugr5s39Jnfk2M1aS+NLcNaGSQUpoI2c9cnuitrdebanNBv4WvF73QUoOlaW
	 w/hKr/WLrJHOqT8iLIlV8imvg1hXiQV9T/wDVmuBzMss5R1ZDYg9DMrqzdZP393eMoxDD
	 C3UJr1yWxAiajtnDveK4nzIKgoIfWqRhatEjlyfGWdkU8BfuQuxURk8hzMWQ+X+Gkdlw/
	 GM0zyM+SSVICp3WzHrPzaINHZqcff6/7MMow3syctmynL04ODali8W/sljFGrGiOus5GP
	 bUdofIIO0qofHS7JdSMEpeKKK/I6QrJUShyI8M778aLj6bJWdgJ8qtpnNTd75UezqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEt5a6jImtHZKV0th4FKci4P7NZN2Lw8RJ6a9kXI8+A=;
	b=rj/lOGHb10hr/TMP2dDCpYJuPBCLxde/bKemsek+4DtcE+Xy4nxuHxGi4NRTrhZ0/IVW
	 Xh/cmkZjCSqRLbvw3IH5IvbfDh0KsIE39SjyMFcshAtTJB18CV8YclPFPm87h3c6EwMTc
	 1vRLjtB5aPBeIQ2/cvjO5Oi6EpKMUG3WhI09ZCKw3uVBHF05ivZHvsY8BKu3b9ZXjNeSK
	 2M+rHUpFMxH0tLtoOcuXZiceKkJt4uHPD3qK4pikYRJSf9+97p81naw8LXTL9z+LZk8tL
	 knwBnVvu49564fthYARjwm0X1jYfl1AO8dsMpeZJSzgbnildtGdbxijwKfn9CPXQgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQ3dZx4s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2E160A261B;
	Thu, 10 Dec 2026 15:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EQ3dZx4s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1235C1F00A1B;
	Thu, 10 Dec 2026 15:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914878;
	bh=MEt5a6jImtHZKV0th4FKci4P7NZN2Lw8RJ6a9kXI8+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQ3dZx4sUx0O2DiC7hAPV6PD3E8EdoYbsgdggDzGWKZAntcen4R/HDkOf+IZF0SiU
	 kJOkx7shlHrIWPqDpG2gi7VDSL+wJ8LmQvVfGATfaHPsEMwSJnhkr3FunSmSJhqkuO
	 +fTurC0RwXn11KwhFFTuVDhFSd1bj/68RL7kyJ9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Heiko Carstens <hca@linux.ibm.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 423/592] s390/cert_store: Fix return code handling in invalidate_keyring_keys()
Date: Thu, 10 Dec 2026 14:38:14 +0100
Message-ID: <20261210134042.997482133@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 1be070c4dc6edbfb015e72156fadb49fbaef47b9 ]

Add missing error handling in case key_type_keyring.read() returns an
error.

Fixes: 8cf57d7217c3 ("s390: add support for user-defined certificates")
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
[ sashal: Retained kcalloc() for the key array where upstream uses kzalloc_objs(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/kernel/cert_store.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/arch/s390/kernel/cert_store.c b/arch/s390/kernel/cert_store.c
index 45de5aaca430e..31feebc10b400 100644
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



