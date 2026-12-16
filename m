Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444647;
	b=EHK2jUZefs29VmikzsiGmxLSodAX/IKxoAScYrA7Z2mERhAJmzmN/dx2hbwO3P72a/9e
	 51euY/eDTM1gwifSzY/99WSgNsjaBt/PtUNtp3Yg+GVqRH6hOCAsfSmOf7OZDGdKsQmw6
	 sxJPZraXzvH9xcLbxYnZQRF0GcxWxK5B/PDHceZ4bCOuHN83A8R1WhwkYF7hTQ4wUA6/j
	 6SBTJaxGWXb0tK8TiCL11K4HX4ESWUdbYIFGPIRADazINobouLsyw/WaHPJ1Y2nKTlgPD
	 hz/vsNd/2ZWIA6lJkRRJrlkUkPXgKMgG2B2i72appxkjN9MtpIIEsfxahCK4yq+qaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ndqx7Nn60hkIbdII34Qvw5cscDLyCLAysnwUpxtZ/Aw=;
	b=hfk0lKIQ6A5qZ2j5x4oOHVViOoP0mm+96suATHLE/XfOMEawAxKDDLGGwV7XqoznVsyn
	 gM7atmsWl96k/Bo0JHpOOI2kOB7tY2GEp0bctRTjM54RFTvkpmR5XsRCGHChMb14IeAC5
	 6a8jAdLg6lebGgjufOazb/CRfvQXkjgYfjaK/JZ1JlSIfcVMGh6f/K0uaQNoNW6+yfs9+
	 6MAEiwSd8S/ADTvaz4cCFyBT/GloWwEE/0vts7dWhZG03qVXwa+LKmh+64DkLgtMtHebR
	 EkNx+QS6T1zQPY0MeMN+fvLSth32hbNcinSRNA1lIWugOLesQOU7pX76KSi5ZEDiReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fOgp866Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F310606A689;
	Wed, 16 Dec 2026 18:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fOgp866Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 940291F00936;
	Wed, 16 Dec 2026 18:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444647;
	bh=Ndqx7Nn60hkIbdII34Qvw5cscDLyCLAysnwUpxtZ/Aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fOgp866Zpl/qC8UVQwg7u3a8i8wKQh90/pbij/OEFB6tXfZ0AXKqWqa+FJfj9Li9D
	 ZpwveZkwqvPLHoKbekOKPCbd5bUE2wKbO5lW6EGgFhibu8z+FY/5S0S3bIoXRiqRr1
	 N8XFuK85SjSEX+eDP52Zcr9D9fvYpfcZMtrMBL+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chun-Yi Lee <jlee@suse.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 182/540] Bluetooth: SMP: Fail if local and remote public key X coords match
Date: Wed, 16 Dec 2026 15:47:19 +0100
Message-ID: <20261216145251.179731415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 4adcb120bc4d6..edb2a11ed2fba 100644
--- a/net/bluetooth/smp.c
+++ b/net/bluetooth/smp.c
@@ -1929,6 +1929,16 @@ static u8 sc_send_public_key(struct smp_chan *smp)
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
 
@@ -2777,7 +2787,8 @@ static int smp_cmd_public_key(struct l2cap_conn *conn, struct sk_buff *skb)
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



