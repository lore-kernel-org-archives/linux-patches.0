Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388397;
	b=20PeUZb9H5NO/HjOiWzcKSO1ok6DEhdQ3u9mxcgnPxiJXKd29Uz4mLslWYWI4AhJsV9N
	 O01g8lSzOlHzH0fiq+5VtBfzOopmNDalk7RJYr4VUoWvLe3tauqtgzmlqO5m+MQofcYk+
	 N1DlfJplvOgdOFvIok6UbucOzIE6VAEHjFPOBzRFXsxPFatNGA/8vH4iFCOiSFJO472YG
	 EHe42KeBFjxrrS4Zdi6lVL8639prUI0ZNMBdLJqzvxTrkL8xqfSaNt6kDJ3gl3YjaxRU3
	 1E6GpqW8+M0YJGeWjbux96c6HeTUH4uxxtykGSbOsSwEbuQ/jKY9CNPbREfIAjWdSNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OI/GWBQEIvh910ass2nua2eZPXkSy6BzBnVo4eTRWpE=;
	b=MFVMDh7OjR6y7fCAD9jvbPzvYg70Tzr0l/1Dmqg9kT+yqnUsqbeQDZzPS7HgFKLq8BPV
	 gC8Gvevbg8VWSQqNVDEFOXwbN61EK2G0NT47OaWAay3TWbakHR2fbCkLc3T+gAt6lWbDe
	 telYt0BEoL5CdeRxXz3A1qmqLUS3b0kZwdNV3UUTaXJjZ7bC055ZJJuLt96hsmdhhM/4C
	 W8iHNZldgXriHPIs7N0ltoLkNssOovCkW71omTz7Ui/x9sagK3sUOu8Nvc29FPEIH/Uli
	 xSHj3IPgdARFjAsS8Q0DFgvoK32wuA+DAmiiwKquFzI9l70S7uFi7/nJT7DDkMv67IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pcILhN9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2D7606A322;
	Fri,  4 Dec 2026 12:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pcILhN9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510891F000C2;
	Fri,  4 Dec 2026 12:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388396;
	bh=OI/GWBQEIvh910ass2nua2eZPXkSy6BzBnVo4eTRWpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pcILhN9t5M6kSHnDKA49M1uotIakf84ktmcK8aUE3TzOZodM6GdCwos5WL4ETqMRk
	 fZ/X7jI0I7To+nXU6Qmo8IM0nV5onDvOLG4TjKIVRgkjk0QYvzzg5KBw8g6ZavpgS4
	 /KxvxDYWVHuXCODPquYDNFs8Y9krOALvwTQE4VSw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Uttkarsh Aggarwal <uttkarsh.aggarwal@oss.qualcomm.com>,
	Peter Chen <peter.chen@oss.qualcomm.com>,
	Heikki Krogerus <heikki.krogeurs@linuc.intel.com>
Subject: [PATCH 6.1 0597/1059] usb: typec: ucsi: Set ucsi->connector before enabling notifications
Date: Fri,  4 Dec 2026 19:02:08 +0900
Message-ID: <20261204100659.598217843@linuxfoundation.org>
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

From: Uttkarsh Aggarwal <uttkarsh.aggarwal@oss.qualcomm.com>

commit 5b4b83c2ffe8740f6f3e54ea4d4962a62c063ef1 upstream.

In ucsi_init(), ucsi->connector is assigned only after the
UCSI_SET_NOTIFICATION_ENABLE command completes. But once that command
is sent, the PPM is free to raise a connector change notification at
any time, which is handled through:

    ucsi_notify_common() -> ucsi_connector_change()

ucsi_connector_change() indexes into ucsi->connector to get the
connector and schedule its work item. If this notification arrives
before ucsi_init() reaches the "ucsi->connector = connector;" line,
ucsi->connector is still NULL and the driver crashes dereferencing it.

Fix this by setting ucsi->connector right after the connectors are
registered, before notifications are enabled, so it is always valid
by the time a connector change event can be delivered. Also clear
ucsi->connector in the err_unregister path so it isn't left pointing
at freed memory if a later step in ucsi_init() fails.

Fixes: 0482c34ec6f8 ("usb: ucsi: Fix ucsi->connector race")
Cc: stable <stable@kernel.org>
Signed-off-by: Uttkarsh Aggarwal <uttkarsh.aggarwal@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Heikki Krogerus <heikki.krogeurs@linuc.intel.com>
Link: https://patch.msgid.link/20260929092939.1806907-1-uttkarsh.aggarwal@oss.qualcomm.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/ucsi/ucsi.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1393,6 +1393,14 @@ static int ucsi_init(struct ucsi *ucsi)
 			goto err_unregister;
 	}
 
+	/*
+	 * Set ucsi->connector before enabling notifications. A connector
+	 * change event can be handled as soon as the notifications are
+	 * enabled below, and ucsi_connector_change() indexes into
+	 * ucsi->connector, so it must not be NULL at that point.
+	 */
+	ucsi->connector = connector;
+
 	/* Enable all supported notifications */
 	ntfy = ucsi_get_supported_notifications(ucsi);
 	command = UCSI_SET_NOTIFICATION_ENABLE | ntfy;
@@ -1400,7 +1408,6 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (ret < 0)
 		goto err_unregister;
 
-	ucsi->connector = connector;
 	ucsi->ntfy = ntfy;
 
 	mutex_lock(&ucsi->ppm_lock);
@@ -1414,6 +1421,7 @@ static int ucsi_init(struct ucsi *ucsi)
 	return 0;
 
 err_unregister:
+	ucsi->connector = NULL;
 	for (con = connector; con->port; con++)
 		ucsi_unregister_port(con);
 	for (i = 0; i < ucsi->cap.num_connectors; i++)


