Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438156;
	b=Vae4rl5cPMdZB5UxdtKAIuf4gPVNznu0rcl0/aIIQ65+Kvv2UzaHZtjKMgkO1fx9+Qbk
	 XT64PWWi2rwsbs//u/D0n8HlU7e2clvLGTcLPTgj50N+AFCLis92xbTuWXbt4UsaliYjJ
	 CLKYWPla5rOtn2Mv6abwVg73cFSKCPwe3XQKyu0Kd4tDp5zmjo/PzNK9sHqDs6nNeEhPz
	 punRCl1es0oJAML/YSfWQUyqlhXSAArbArH9zpINQDSPNIlLXOonMK0qyuKrh7ce4cfzw
	 z+Y0BOaMebQR5LxkJnCKM2N/tBufOWuK3pFnCaPXcjDD9R8MRIPAtpD8/MSjyv139zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/zHHCdWaQtY3+QiKd05/VED7h2wu14aJffS3YpJKyk=;
	b=J2yq0yZTTa4RBLZD1BJjdjL21ndR2SVZaMKNPHkcQDK5q5j1flFxROZXLFNZU17CqIoM
	 7jKFlwRxLKk3pjbUwPCUuhIlR64Be4HrGOJsL0dXjjknc84pz9IR8S+sHufEOnSrBy7e+
	 0SWsErJrA3FbYpdVqIhNLFhYarFcXUNO+y1a/WmTYqMSzNOu6g0/SppEB0XYCQhQB7LKI
	 81cwWfpmZDzgnc48paVtynbOu8llEh+5lrYmKdrJOz9eZQoMAw98WoDoa6U54d6QJHKdd
	 FwijW/kBcnkgoc+lVHDBZX7Kgr4r/uNCoapFFt5FIR//ng5Es2WraO+QV9FMKz0NEQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WoKfGgxH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C2F606A320;
	Wed, 16 Dec 2026 16:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WoKfGgxH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A591F01562;
	Wed, 16 Dec 2026 16:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438156;
	bh=1/zHHCdWaQtY3+QiKd05/VED7h2wu14aJffS3YpJKyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WoKfGgxHmuEu9x1I5RmY3DNJNnEsiKVpHuHEdi6ZZwHWSLi91ghNA8dendLJMSNGr
	 iwSmJ0sEjCxh6PaMT1Gsmqwk2ljovOOdns3iB8uU+YZGL5d/awospMYEkMhnGpFn98
	 cj3XmUCiO1/qCXGUPJKd/LCRlWowwdPhhRy4nuio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chun-Yi Lee <jlee@suse.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 243/986] Bluetooth: SMP: Fail if local and remote public key X coords match
Date: Wed, 16 Dec 2026 15:41:42 +0100
Message-ID: <20261216145335.243042080@linuxfoundation.org>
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

From: Chun-Yi Lee <jlee@suse.com>

[ Upstream commit fd038b82c71baa8dfb80e1781e53c0dbbda84e70 ]

The commit 6d19628f539f ("Bluetooth: SMP: Fail if remote and local public keys are identical")
 patch be introduced since v5.13. Looks this patch can handle the
CVE-2021-37577 issue. However, it only checks if the full 64-byte
public key (X and Y coordinates) is identical, which is insufficient.

In CVE-2021-37577:
Bluetooth LE and BR/EDR Secure Connections pairing and Secure Simple
Pairing using the Passkey entry protocol in Bluetooth Core
Specifications 2.1 through 5.3 may permit an unauthenticated
man-in-the-middle attacker to identify the Passkey used during pairing
by reflection of a crafted public key with the same X coordinate as the
offered public key and by reflection of the authentication evidence of
the initiating device, potentially permitting this attacker to complete
authenticated pairing with the responding device using the correct
Passkey for the pairing session. This is a related issue to
CVE-2020-26558.

Furthermore, according to the Bluetooth Core Specification, the remote
and local public keys should not have the same X coordinate:

Bluetooth Core Specification Version: v5.4
(7.1 PHASE 1: PUBLIC KEY EXCHANGE)
"If the two public keys have the same X coordinate and neither is the
debug key (see [Vol 4] Part E, Section 7.6.4), each device should fail
the pairing process."

Bluetooth Core Specification Version: v6.0
(7.1 Phase 1: Public key exchange)
"If the two public keys have the same X coordinate and neither is the
debug key (see [Vol 4] Part E, Section 7.6.4), each device shall fail
the pairing process."

To ensure both initiator and responder roles strictly enforce this rule:
- In smp_cmd_public_key(), restrict the check for the initiator to
  compare only the 32-byte X coordinate of the public keys rather than
  the full 64 bytes.
- In sc_send_public_key(), add the corresponding check for the responder
  to verify that the 32-byte X coordinate of remote_pk does not match
  local_pk before transmitting its own public key.

This makes the validation compliant with the specification and mitigates
CVE-2021-37577 across both pairing roles.

Fixes: 6d19628f539f ("Bluetooth: SMP: Fail if remote and local public keys are identical")
Link: https://nvd.nist.gov/vuln/detail/cve-2021-37577
Signed-off-by: Chun-Yi Lee <jlee@suse.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/smp.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/smp.c b/net/bluetooth/smp.c
index df4bc0733b133..d7b183d40e515 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1935,6 +1935,16 @@ static u8 sc_send_public_key(struct smp_chan *smp)
 	}
 
 done:
+	/* Check if remote and local public keys are the same and debug key is
+	 * not in use.
+	 */
+	if (!test_bit(SMP_FLAG_DEBUG_KEY, &smp->flags) &&
+	    !test_bit(SMP_FLAG_INITIATOR, &smp->flags) &&
+	    !crypto_memneq(smp->remote_pk, smp->local_pk, 32)) {
+		bt_dev_err(hdev, "Remote and local public keys are identical");
+		return SMP_DHKEY_CHECK_FAILED;
+	}
+
 	SMP_DBG("Local Public Key X: %32phN", smp->local_pk);
 	SMP_DBG("Local Public Key Y: %32phN", smp->local_pk + 32);
 
@@ -2783,7 +2793,8 @@ static int smp_cmd_public_key(struct l2cap_conn *conn, struct sk_buff *skb)
 	 * not in use.
 	 */
 	if (!test_bit(SMP_FLAG_DEBUG_KEY, &smp->flags) &&
-	    !crypto_memneq(key, smp->local_pk, 64)) {
+	    test_bit(SMP_FLAG_INITIATOR, &smp->flags) &&
+	    !crypto_memneq(key, smp->local_pk, 32)) {
 		bt_dev_err(hdev, "Remote and local public keys are identical");
 		return SMP_DHKEY_CHECK_FAILED;
 	}
-- 
2.53.0



