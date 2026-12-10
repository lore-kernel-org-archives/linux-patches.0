Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912482;
	b=3edB8zKlo55Gj27Cf9UytmKOgDbyNiGDmtH9PitnNHBwuj8Z1e9GVJcR0/o8xJSDskNy
	 8T8GNujxEX+e6RJTA+Pty6u8C8dPvre8egKLqiywYI72/B9zbHByJdDNkj4JSWd+2hlLQ
	 wt9u0gMlI8SW3CNCe+nyNvyR35q1o+kUynFgbzBHEl16+hJ+6GpoCsrk+SwnzGygn7rx0
	 1QyPH60bcjNVtYL6UQZHS27Y2805b5sfl9oWxj2VxNQ5kqeRBMgR8QftuyiBzvX13qmpW
	 HeV/rYf7KALralKfoCKhIHKGsSB1EEI0/5tVJufWyF2HDbnEUM3jz+TNTIl5+yp2RTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bjydYupErrkil06y3qIMhmdBVlNxmevyS7Xa4f80vfs=;
	b=0PXy2IEKBAc4fm8MGeAzbAuktVLC3vEmCI3UVoTHoiVHZu5IHwE0ExeNXER2HQkSitUr
	 zrLcUZ/3X6JZrPw9Twos1XnQrniwsZ00f2f8NvzeY38CyLJpei36HgVYdj9/2mvo6K3QA
	 inR33F0CCb+WdcN7yUvmdTAwAdnzdnhPdp4JZQTNdG1nZcn3IQCuxrEXSxmRqliWBwTrs
	 LZoLAA+VfCRbT02iFIZAhZX5sAa+PXPAIR34u+eP0BV8TuPuPH1ZJOXEsM5PpsKO+SWhd
	 gGdb3BbNZUUdvRk68zq+OyNoz+cA+4RL6aFafV/zuiaHHwD5oEYqZ5FmjNuiHXfs0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYjuXYTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CAA606A697;
	Thu, 10 Dec 2026 14:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CYjuXYTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D17F21F00A07;
	Thu, 10 Dec 2026 14:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912482;
	bh=bjydYupErrkil06y3qIMhmdBVlNxmevyS7Xa4f80vfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CYjuXYTv0WTDsy/awZuLRGr+3HtKYPCUbaTd0GcZZQhOKPsxXYfURCHFQ/nBGWmvp
	 SUKOCPInyyWHc7uiwyZDhcLfxMl6pqEMNYr4d9Yiddmm1sqmrA75XQOZZGDYjeAcAs
	 jHLt3e3G28WSYbgWfUmWRX2nMY5CK/V7vbnKeY20=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 330/588] Bluetooth: hci_sync: Update the CIS host feature when enabling LE
Date: Thu, 10 Dec 2026 14:36:42 +0100
Message-ID: <20261210134040.484353021@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit e24bfbc5e20711dafa0cdc2b3325c69de1cff068 ]

The Connected Isochronous Stream (Host Support) feature bit is only set
during init, based on LE being enabled at that time. If LE is enabled
afterwards without the init being repeated, as happens when the
controller is still auto powered on after registration, the bit stays
cleared and controllers enforcing it reject LE Create CIS with Command
Disallowed.

Update the bit whenever LE Host Supported is written, so it follows the
LE state.

Fixes: 709788b154ca ("Bluetooth: hci_core: Fix using {cis,bis}_capable for current settings")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Adapted the call to the older one-argument hci_le_set_host_feature_sync(hdev) helper, which already checks CIS capability and hardcodes bit 32 and the iso_enabled() value. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 906b419e720b7..300cafbeb9e0f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3626,9 +3626,12 @@ int hci_write_ssp_mode_sync(struct hci_dev *hdev, u8 mode)
 	return hci_write_sc_support_sync(hdev, 0x01);
 }
 
+static int hci_le_set_host_feature_sync(struct hci_dev *hdev);
+
 int hci_write_le_host_supported_sync(struct hci_dev *hdev, u8 le, u8 simul)
 {
 	struct hci_cp_write_le_host_supported cp;
+	int err;
 
 	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED) ||
 	    !lmp_bredr_capable(hdev))
@@ -3646,8 +3649,16 @@ int hci_write_le_host_supported_sync(struct hci_dev *hdev, u8 le, u8 simul)
 	cp.le = le;
 	cp.simul = simul;
 
-	return __hci_cmd_sync_status(hdev, HCI_OP_WRITE_LE_HOST_SUPPORTED,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	err = __hci_cmd_sync_status(hdev, HCI_OP_WRITE_LE_HOST_SUPPORTED,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err)
+		return err;
+
+	/* The CIS host feature is set during init based on LE being enabled,
+	 * which is not repeated when LE is enabled afterwards, e.g. while the
+	 * controller is still auto powered on, so update it here.
+	 */
+	return hci_le_set_host_feature_sync(hdev);
 }
 
 static int hci_powered_update_adv_sync(struct hci_dev *hdev)
-- 
2.53.0



