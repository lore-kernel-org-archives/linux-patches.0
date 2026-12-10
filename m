Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911549;
	b=kvP/2Ri7BcRYfxtEl0D0fHaH3Ls1TISaNgGbNs021K7cPh2YlxPjhoo3nTh2toKx1as6
	 zhgwuivFXuoSrYdCjJL2bL90Pgw2NCk1byqznOOM2Zy+4mxgl938FgqdJCzBq9td9Tn+U
	 sbo1H17+PcsLC9Pv5qaDc+MwtUpbz8IpiHjgZrIr01WEfg0AFIXlwNLcOCaZrMWn7W5gA
	 2FKUPxywdSar1ZcGpWLqjPM6vWlTX41iMyGM5EW/atVckndfZeRx6CXfLkMc4fbSC0J+j
	 RwsV4iiiOd5IyAm9LaSgpc3p3rMjn8l4wxCPdUV1XNLo6jed0xxau0sG/2rD7LTOt4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Szi/q+ih7zjgfuC6Omg9Fo/Mj6HwIMC0rpMNfJm4oZI=;
	b=XPSBy7txg19xii63XpisKdWfjV9ug05OtZyb4QvVHll0g8anFxm1TwTIWKJQnOXiKJcz
	 juDe9aMDZph+SSStOMDLvnIonwSzUJLsxlm8AGA5UiuZy2XfCzF8lv7PXqptvHcVxeIcx
	 EB0qvhlxIqXJTTJaaxMOsRM+PIYx2ChPKz035ER9dfKfz7QHV7c+Tc724OJRS7AipxjFl
	 Qn41IWTPwRcO7OFuPD4gKIeYeP3YpySWFvavsgV3SL6Sk5MO44MhcRXIsH3g9R5X39YGZ
	 Xin3I63wZdGnTmHalv8cokWg+/2//z2UUfC8T6iX8sUi0bPcOuonvY1mZlWhSK9cdiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k9+AvClI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53667606A68F;
	Thu, 10 Dec 2026 14:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k9+AvClI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F661F00AD6;
	Thu, 10 Dec 2026 14:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911548;
	bh=Szi/q+ih7zjgfuC6Omg9Fo/Mj6HwIMC0rpMNfJm4oZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k9+AvClIxSKZ8PTDfMz5pOZUzh00BcbEjzKSj008tlDAF7FOT6M+gcwEkXDxfF5HL
	 8EmVYSwUeasjEF2wjguSu1p5i8S2ipdOJUjG1oxjvTe0MN8RFTF+YAsxAWQlXF+9gc
	 L65bFBAxAwzm9YQpN+umCmMA6G76Cb0gJtDwXZyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Haobo Cheng <i@4t.pw>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [PATCH 7.3 506/509] usb: typec: mux: initialize orientation switch array
Date: Thu, 10 Dec 2026 14:40:53 +0100
Message-ID: <20261210134036.769609006@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Haobo Cheng <i@4t.pw>

commit 03f220903fa4b0c2adb4f342ed46e9fd91cac86c upstream.

Commit a53b4f9c51a9 ("usb: typec: mux: avoid duplicated orientation
switches") started using the orientation switch result array as state for
duplicate detection, but left the array uninitialized.

The first match therefore scans indeterminate stack contents before any
result has been stored. A valid orientation switch may be incorrectly
discarded as a duplicate, causing fwnode_typec_switch_get() to return no
switch.

Zero-initialize the array before collecting matches.

Fixes: a53b4f9c51a9 ("usb: typec: mux: avoid duplicated orientation switches")
Cc: stable <stable@kernel.org>
Signed-off-by: Haobo Cheng <i@4t.pw>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Link: https://patch.msgid.link/20260804083434.20885-1-i@4t.pw
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/typec/mux.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/typec/mux.c
+++ b/drivers/usb/typec/mux.c
@@ -81,7 +81,7 @@ static void *typec_switch_match(const st
  */
 struct typec_switch *fwnode_typec_switch_get(struct fwnode_handle *fwnode)
 {
-	struct typec_switch_dev *sw_devs[TYPEC_MUX_MAX_DEVS];
+	struct typec_switch_dev *sw_devs[TYPEC_MUX_MAX_DEVS] = { };
 	struct typec_switch *sw;
 	int count;
 	int err;


