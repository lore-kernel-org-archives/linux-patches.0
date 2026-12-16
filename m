Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436224;
	b=aBK8unaIsBxGbZV6zCoCfIoPkn3PNa46elYovpy+eLH4RKJbe+caxcxP4RDMtvguuQQJ
	 D1G5UlCDvzSKX9ZSwIuGCfhwhazLIvrPzOnUGs8RRS2ggKDHO+HEZBAS6Wtb0P9ysOpfY
	 1+9fAvZmPIATlhe1vqYvompyIDsxHTu3cy+Oztd35QKx5ewuEouXh1e6BWrpEvSEk0k91
	 TNffYPW5ZIwSNRXbVBPvykLuxf7NjwHx99zK/Ara/Xl+Q7NVPDpNa8OGPp2f+vhac4KYO
	 ysVA7tc2iqjtAsjIR9vV5toDyeo+wzcbAIV+VGIItyCkVTEJeDnUZ7crw1rE5giLJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQJvooBarupRIh936IzNdB+RisuEKlNAhKLw00oJAGw=;
	b=l9nTYOSklAT3VmfI/ByHQR+3S2/bRgpZHTmd46yQKr6f/s7bXFCNTTHwK8eIK+Uq4g7l
	 0CbP3e6SScvRAKM550KWL32Xb3Y4RmzN9sgSWgvOkCy2VBVzV2lf1z0gXWXM7sAGXq+4i
	 Hn/xeUkUBMIaB94SDi7u1/0pzSq9Kso4vQctiMLIECEx3JJ1PsIqgfqpOAmEcEi2hXJDO
	 u1s9IFJAxdMV6F2UN+X2+4TSbQXJzc50mtGR1jXbhYrGf94IRBLcWXTlblF0EOEM5IA6H
	 q8XFKj414f7f+QhrEGryVo99Kwtcq1LTzBTrAtmD1EzHJc9ViIaNPx/sVCwl/vbYvsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=meZ1ZSuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8C2606A334;
	Wed, 16 Dec 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=meZ1ZSuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 178F11F0156B;
	Wed, 16 Dec 2026 15:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436223;
	bh=gQJvooBarupRIh936IzNdB+RisuEKlNAhKLw00oJAGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=meZ1ZSuDSafS/5XjgYMTFvGjN4GgnvoRwak4fuzozX+JBY2G07ZLPULIRX8NUr/aO
	 ne35aJIpFIA+BNBwYDCF7tnOfc8vrCP0q8iBzN2zRWsxnlm+kaHKoLGQ6FnP+nY1Ea
	 YKKPtoqy/gi7TgoXU5Bwuu7BzL92wJU+H07G5wGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0978/1124] wifi: nxpwifi: validate ext_scan buf_size against event buffer length
Date: Wed, 16 Dec 2026 15:51:59 +0100
Message-ID: <20261216145407.302772852@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Tristan Madani <tristmd@gmail.com>

commit 16c49b85ee7ac5f63eb4c2ae99d30a66774042d6 upstream.

nxpwifi_handle_event_ext_scan_report() uses the firmware-provided
buf_size to determine how much scan response data to parse, but never
checks it against the actual event buffer length. A firmware response
with an inflated buf_size causes reads past the event buffer.

Add a check that the declared buf_size plus the event header does not
exceed the event skb length before parsing scan results.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/scan.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -2454,6 +2454,15 @@ int nxpwifi_handle_event_ext_scan_report
 	u8 *scan_resp = buf + sizeof(struct nxpwifi_event_scan_result);
 	u16 scan_resp_size = le16_to_cpu(event_scan->buf_size);
 
+	if (sizeof(struct nxpwifi_event_scan_result) + scan_resp_size >
+	    adapter->event_skb->len) {
+		nxpwifi_dbg(adapter, ERROR,
+			    "EXT_SCAN: buf_size %u exceeds event length %u\n",
+			    scan_resp_size, adapter->event_skb->len);
+		ret = -EINVAL;
+		goto check_next_scan;
+	}
+
 	if (num_of_set > NXPWIFI_MAX_AP) {
 		nxpwifi_dbg(adapter, ERROR,
 			    "EXT_SCAN: Invalid number of AP returned (%d)!!\n",


