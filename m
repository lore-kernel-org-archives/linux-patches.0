Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386984;
	b=OfJesbGVluawXd1joUlo2woJu068xF7jKEgMpBOBkz4fbIeioSCjS5BkDudtFYGBvKm8
	 bsU1aZv5cv/0xs4xY8ybNsRN+rhnRUGWaHX7ikmQoUeJEoQsQdc8FNnEYtA/0a7z0JfW0
	 rI0ROhV2Ocp6gb4Wos06bohrvl6lay2PhYmhdte3dBqgMte8uZwJpSoiyzrNDFS0uvola
	 1FHIfkgb64p+m77nsRjdq8fe0+l9vU+lEQ5kPQZZGyCw5uVZTsiQQ+aXCdPd9nF5ZnqwM
	 vH3nPxyEmbuOoiKCIDobK36bEs3DiKHrOgVjUIpVeMfsoncn4mXsn/ggEqI2a2UTpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oF7isluX/jt7YvPRpGpIGXFVZYTDbR3I+GqFOC4Vqlg=;
	b=aos1NRn3RVVKYRXehEX63KZIXa4hwAfUxdecHbYd0WxWlfOOrw7i+RH4WukItuxTmf6U
	 Ohqhksef5AnjPi7MCJGLlHaOgNCZK3QxIZ0sjD/qtrTrgkfloTDNg5dqLIAfFzf1iHPwF
	 ZukLAr0C7o7li1dlMmX1K1kOZRK7fqAdnJYOSPpd0bcDpqdQoG/JZBJMFHvzi593YGpxc
	 GB+dVxvP2LoD05iBlplYAj3Un89WXtWXR7DkbuFDS4M8ES3fYBuEO9IbuScetm/+b9nQU
	 E5u47fhsgmLEV3aJ29eIUTDgH3f28JxSmc2ydYDB+USOJcqSm1RL8V8/2NRZ2T4wVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgdzHHzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEBE606A322;
	Fri,  4 Dec 2026 12:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgdzHHzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360F11F000CE;
	Fri,  4 Dec 2026 12:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386984;
	bh=oF7isluX/jt7YvPRpGpIGXFVZYTDbR3I+GqFOC4Vqlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rgdzHHzyuUOs1CAqVCdV++3sYH5bkSUfRtrjBHYG37CuqwioQaswOuuryWzK+rEFy
	 r7j2yEtsGGpBEWaLCNscrt7poJmX8en/YgHvgw67UlMMSSG4n86GsnMiVttl4fcOZu
	 jxIDkAtdNh3HUnWhu8dk5Dzkm4aItr8VjQpWauPw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Catherine L <catherine.l@intel.com>,
	Kiran K <kiran.k@intel.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0084/1059] Bluetooth: btintel: fix buffer over-read in fw payload
Date: Fri,  4 Dec 2026 18:53:35 +0900
Message-ID: <20261204100646.288274541@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Catherine L <catherine.l@intel.com>

[ Upstream commit f92b7bca985205082c86140d0bd7c86c5be00efc ]

The firmware decoder cast fw_ptr + frag_len to struct
hci_command_hdr and read cmd->plen before confirming the
header and payload still fit in the remaining firmware
buffer.

Add explicit bounds checks before each dereference:
1. Reject if the command header is not fully contained
   in remain.
2. Reject if the full command including payload exceeds
   remain.
3. Log the offending fragment length and remaining size
   before returning -EINVAL.

Fixes: fbbe83c52bc0d ("Bluetooth: btintel: Create common function for firmware download")
Signed-off-by: Catherine L <catherine.l@intel.com>
Tested-by: Kiran K <kiran.k@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/btintel.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 3adfe01166c5e..fca0c25cd4662 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1002,7 +1002,29 @@ static int btintel_download_firmware_payload(struct hci_dev *hdev,
 	err = -EINVAL;
 
 	while (fw_ptr - fw->data < fw->size) {
-		struct hci_command_hdr *cmd = (void *)(fw_ptr + frag_len);
+		struct hci_command_hdr *cmd;
+		size_t remain = fw->size - (fw_ptr - fw->data);
+
+		/* Ensure the header fits before dereferencing */
+		if (frag_len + sizeof(*cmd) > remain) {
+			bt_dev_err(hdev,
+				   "Firmware buffer overrun at header (frag_len %u, need %zu, remain %zu)",
+				   frag_len, frag_len + sizeof(*cmd), remain);
+			err = -EINVAL;
+			goto done;
+		}
+
+		cmd = (void *)(fw_ptr + frag_len);
+
+		/* Ensure the full command (header + payload) fits before use */
+		if (frag_len + sizeof(*cmd) + cmd->plen > remain) {
+			bt_dev_err(hdev,
+				   "Firmware buffer overrun at payload (frag_len %u, plen %u, need %zu, remain %zu)",
+				   frag_len, cmd->plen,
+				   frag_len + sizeof(*cmd) + cmd->plen, remain);
+			err = -EINVAL;
+			goto done;
+		}
 
 		frag_len += sizeof(*cmd) + cmd->plen;
 
-- 
2.53.0



