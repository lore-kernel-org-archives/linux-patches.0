Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384370;
	b=Zl+cSGOrfc19qg+dP+kn0jVgVj1qNO01BYBpQFbHtOtPWu716bWF8WBZBBEYSGQsLJPN
	 E5he6DNRW9/XFYuYOftDCR2jTSQJOhmAEOYIdflM6y43x3N6yFBFY3T/U8u6dz6IKQt0p
	 MVkPOVFOJfja6Ni54hR+05ROFkpkroixPMfEmc3pwM8q54EA3VgFKiTfvgfbVBxw7rrqY
	 mlTPljj3rJyCnLWSVDafmpD9DkNmVdUi7D3kSybC5hrZdwD5jhyxG/WZR2rbB8CiOuz6N
	 TN7grSHGzlBK/shSaqw6OZafdiZdfAaYlZv3t6pP6DqCS83PjGnMBD6MgSdP5NqcYrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yPkOSF7BKMSJb2rWZM3/I3UUnWCBuYz/bKqg2mHsd9g=;
	b=VTASmoVoDZPv8KY0MGQerFRqvMN8lvCZR1OqEthxJAZjBJHd4vliHe5P/1acrKXnx3IE
	 yk5i3+bh/f+UlgM0/eyKquli8MgobnAlJ2uoQH1uT6Q/xGIMYJmxiNkhjNIpTtYEFEG2d
	 Trzx4/jTGB1OBbaGfOQg2TA5gYQ6rw8tdLleGpp7MpKzeI5qWKuQej13euhHtzXpvN+TP
	 M0XzRgynwlhMagHd/HYTomxNgF2mjRKZPlKv0x2YCRDRJY5Ytjf5PRJxlibbWP0g5bGo8
	 MKv/Sr0o8vZpN/uUvH+oSITSk/YognQEqlEUq0h4QGilO/0ZHEyVnRocLodzgK7OVCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2LIfalx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61878606A322;
	Fri,  4 Dec 2026 11:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k2LIfalx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B7B1F000CE;
	Fri,  4 Dec 2026 11:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384370;
	bh=yPkOSF7BKMSJb2rWZM3/I3UUnWCBuYz/bKqg2mHsd9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k2LIfalxoRSf6K2BuDVoNBfuWx48bEZp70BJo4NTlsOEkGNzh+QkT4+OsV4WfBgWm
	 zA+67yYUo/1qmDBdZyc6VcJgZdI+QVLReSaXFxJHPkQ+SG/fEHs+dWcXoHSgJCYZiJ
	 KUKobOuB9BPDiyZhYqYczqRr4u9vM4UtrO7ALhGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tobias Wilken <tooangel@tooangel.de>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0122/1167] Bluetooth: MGMT: Return RFKILLED for Set Powered on a blocked controller
Date: Fri,  4 Dec 2026 18:52:29 +0900
Message-ID: <20261204100705.269286304@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tobias Wilken <tooangel@tooangel.de>

[ Upstream commit 7eac80614300563470cffabf4df2b63616787ee7 ]

Since MGMT_OP_SET_POWERED runs through hci_cmd_sync, powering on a
controller that is blocked by rfkill fails with -ERFKILL from
hci_dev_open_sync(), and mgmt_set_powered_complete() reports it with
mgmt_status(err). mgmt_errno_status() has no case for -ERFKILL, so
userspace gets MGMT_STATUS_FAILED instead of MGMT_STATUS_RFKILLED.

Before that conversion, power on went through hci_power_on(), whose
error path mgmt_set_powered_failed() still maps -ERFKILL to
MGMT_STATUS_RFKILLED. bluetoothd relies on that status: for
RFKILLED it sets the adapter PowerState to "off-blocked" and returns
org.bluez.Error.Blocked for the Powered property, for any other status
it returns org.bluez.Error.Failed.

With the controller soft blocked, "bluetoothctl power on" printed
"Failed to set power on: org.bluez.Error.Failed" and btmon showed
"Set Powered (0x0005) Status: Failed (0x03)". With this change it
prints org.bluez.Error.Blocked and btmon shows "Status: RFKilled
(0x12)".

Map -ERFKILL to MGMT_STATUS_RFKILLED in mgmt_errno_status().

Fixes: cf75ad8b41d2 ("Bluetooth: hci_sync: Convert MGMT_SET_POWERED")
Assisted-by: LLM
Signed-off-by: Tobias Wilken <tooangel@tooangel.de>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 50fb92103a7d3..306dc70ec3528 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -306,6 +306,8 @@ static u8 mgmt_errno_status(int err)
 		return MGMT_STATUS_DISCONNECTED;
 	case -ECANCELED:
 		return MGMT_STATUS_CANCELLED;
+	case -ERFKILL:
+		return MGMT_STATUS_RFKILLED;
 	}
 
 	return MGMT_STATUS_FAILED;
-- 
2.53.0



