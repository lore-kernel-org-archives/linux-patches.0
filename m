Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445313;
	b=QJ9SBHwEF3a7rDFIxcWpHYjsCwRfEdMJwjjNhIjUSfkgw74j/OZcJ3uL6SUrB/5vdbce
	 LsOrB0ZIRCfWtmuuj6E/exCpqN5CWi+luGvkmX70MCqsVZ4Yf0N7yZIIIg1PLe8TH7nJO
	 E0aOy7o1iH4l1Xbv8G2L7RwOwDRpKfbycUMY3ea4HDj6+AmHTinAfUH66Uz+TytkwY7zV
	 u1R1pMK7KOBj+bjUWJrHmHgxjx/cc/RUepch/t88IJpRgdLa8ujSO43YCKr6cvGKVxMsG
	 OCAAUcCfRAblzDy/EW2Mu4Pk0Ews3MCUuZIgMBze2+aK+WbzL9G3VZPMvHY4NRAHCBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=90wkhYEcDTaV8c+6sVWCPVRwqebCU3c+r7j4NZ/KPgk=;
	b=N5aQFQXLR3GZgoKePtHTDza4x0VagiijJ9ABfoYE4IVCP01XXDEfmmHPxcINbisIw10k
	 vATlrpOW4czl2MEWX0G7fL5Aa5DyiuwYfPf/Yq5pAERVWRTWquD9bAh1eLo8K5T+QSox5
	 AltkIBTqGwlnGrRUJRyHsAuTwCZaPfxvqw02FdVqcVc6jnI+7Avj5Tx2wt1tH1wzQTSbf
	 1nm8C6R9HVNYGYx3kwRHBv2uSfx0fdSWh2jCEcbBbsNMwBpY383fXHrEiV2gfE7EYfDWI
	 HUDHPwoVRVlX2i8Ww9xNEkjZq1PyhTIU8dyRW5H/UJHreJkgB09PMdtVFAUMGUu8oBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pslnM6kK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A25A606A320;
	Wed, 16 Dec 2026 18:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pslnM6kK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCCB51F00936;
	Wed, 16 Dec 2026 18:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445313;
	bh=90wkhYEcDTaV8c+6sVWCPVRwqebCU3c+r7j4NZ/KPgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pslnM6kKlH5Fq7DoxipXBYzFhk8BIAR8ggPT60mV+o4BNqR2iVTYV+Jq3hMlap7dj
	 emzfNImQclyq80G2MDnf51qH79ZS1ECMH1C8BatwYIcZ55g/E4UgezKC0DARFnQecc
	 mnJyFVA2zTtPpv8yeGjRuVsr7sE2wcb9JTxMuT5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.1 417/540] usb: gadget: f_ecm: do not notify from ecm_set_alt()
Date: Wed, 16 Dec 2026 15:51:14 +0100
Message-ID: <20261216145257.844301897@linuxfoundation.org>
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

From: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>

commit dd6b7ab9efa052ee67feb660c98e0c5e9545cfbc upstream.

ecm_set_alt() calls ecm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, the device never enters L1.

For altsetting 1 the call is not needed: gether_connect() already
calls ecm_open() or ecm_close(), and both notify. The extra call only
restarts the sequence while the first notification is in flight, so
the host gets two connection notifications before the speed one. The
removed comment calls this a minor disagreement with the ECM spec.

Remove the call and the comment.

Fixes: da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
Cc: stable <stable@kernel.org>
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-2-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ecm.c |    8 --------
 1 file changed, 8 deletions(-)

--- a/drivers/usb/gadget/function/f_ecm.c
+++ b/drivers/usb/gadget/function/f_ecm.c
@@ -592,14 +592,6 @@ static int ecm_set_alt(struct usb_functi
 			if (IS_ERR(net))
 				return PTR_ERR(net);
 		}
-
-		/* NOTE this can be a minor disagreement with the ECM spec,
-		 * which says speed notifications will "always" follow
-		 * connection notifications.  But we allow one connect to
-		 * follow another (if the first is in flight), and instead
-		 * just guarantee that a speed notification is always sent.
-		 */
-		ecm_notify(ecm);
 	} else
 		goto fail;
 


