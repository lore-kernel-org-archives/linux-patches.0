Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441869;
	b=NI8BPF/i0prWoGuLEFpClLxy3Z3+BdwE6JIvHoU1JAEEr1wqWzdxIkKgpBnKq3A02jgQ
	 tByXff0Zs73DuPaMOFbGnTtHQYNbNwR/iHuYPf/axF9ds5zx3Rr5cfOq2oQ1EJWTr+Y/r
	 TcdhvlaGhuE6xRflzjDhkGLI624uP+gdhHPW3xAxwmQI6u+Q4s24o3VaSdDagEBZtRabw
	 1WyDge+JdURuvHo3UyslagA8w09j/XNTzpvKH+7GVz6zRDCg15AEeQvPGV0tQYHKr5VT2
	 7c0+m+298PdEgpCbyknSoXm1tCOl3Yc0vUub32++UaIMQzz2YXSDbrH1iFNG4Ccqf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/CQ6vherMibYlDZEdAY6X3lnjyTjgafkNfo4DlbTeCw=;
	b=covSLIf1KYayteLmeg2n7glf4A0A7dm1N9YPc8EeoO5AEe+OnAVVss/VyBMKA0Q2V95T
	 1XP1btj+2xkTsa6C7CLezfbdQc0YLix1kJfjBZdUoKOybHHsXbTyDHLQqzLpOnigepolo
	 tsIIZgNMkJu/HbhyuWjcvUkwiRwD20xTJ3+QYxf2fjvtSLhzTFcpHfjWUR7lhQS2aUxyE
	 UKWnbphCrHSkt0IrMJCST/Me8WAwoGoArg+0vcw2QyZQPMFAkP6dQ7yI4dvhAbZ6mVirq
	 opos4n1Zh6UeQzya4jjO57w9+KnH78jy/K1ghisZxleKwwscQ0T5Mk5RVXERbP4amFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L+4RR6UR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC361606A31D;
	Wed, 16 Dec 2026 17:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L+4RR6UR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49D8F1F01562;
	Wed, 16 Dec 2026 17:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441868;
	bh=/CQ6vherMibYlDZEdAY6X3lnjyTjgafkNfo4DlbTeCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L+4RR6URG5e/b8QA7P1+BCQgmjILPcOFnWSR8/T9s6qYvqoX6Qr0nDqM0JI4ExQmM
	 dpa1dcH0Plr/YDzmxnRZJI+Bwv0Kxpy47YjlryvmTmrGBqhYlNsmC5cSJIZsll0fGo
	 kOfWFUhfdHuMFd3iiUK53m750i5zSc/d08S/GcTA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JaeGwon Go <ceo@logictree.app>,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 6.12 577/747] thunderbolt: Send header-only XDomain properties changed response
Date: Wed, 16 Dec 2026 15:50:47 +0100
Message-ID: <20261216145321.249926953@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: JaeGwon Go <ceo@logictree.app>

commit f1ae606eb404bca2498b9ad69b923073655556e4 upstream.

Commit 19813551701d ("thunderbolt: xdomain: Avoid potential stack OOB
read") turned struct tb_xdp_properties_changed_response into a union of
struct tb_xdp_error_response and struct tb_xdp_header, so that
tb_xdp_handle_error() can safely read the error field of a received
response. tb_xdp_properties_changed_response() still sends sizeof(res),
so since that commit the response Linux sends is 36 bytes instead of
32: it carries the zeroed error field, and its XDomain length field
says 6 dwords instead of 5. The other responses changed by that commit
are not affected, because their non-error members are already larger
than struct tb_xdp_error_response.

macOS sends this response as the header only. macOS 27.2 (26B123) keeps
re-sending PROPERTIES_CHANGED_REQUEST when it gets the longer response:
after link-up it repeats the request every 1.5 s, ten times, and then
resets the link, about 15 seconds after it came up. thunderbolt-net
logs in and passes traffic before the reset. The same host stayed
connected to the same Mac for about 23 hours while the Mac ran macOS
27.0.1, so the change in behavior came with macOS 27.2.

Send only the header again, as before that commit. The union stays, so
a received response still has room for the error field. Linux
requesters accept the shorter response: tb_xdomain_match() requires
only frame.size >= response_size / 4, and tb_xdp_handle_error() reads
the error field only when the type is ERROR_RESPONSE.

Tested on an ASMedia ASM4242 USB4 host running an Ubuntu 7.0.0-38
kernel, connected to a Mac17,6 running macOS 27.2. With this change
macOS stops re-sending after the first answers, and tracing shows an
8-dword response with length 5, the same as the response macOS sends.
The link has stayed up for over 1.5 hours, about 80 minutes of which
carried a multi-gigabyte transfer every few minutes. Not tested: a
Linux peer, the error response path, and macOS releases other than
27.2.

The analysis, the fix and the tests were done with an AI coding
assistant.

Fixes: 19813551701d ("thunderbolt: xdomain: Avoid potential stack OOB read")
Cc: stable@vger.kernel.org
Signed-off-by: JaeGwon Go <ceo@logictree.app>
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thunderbolt/xdomain.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/thunderbolt/xdomain.c
+++ b/drivers/thunderbolt/xdomain.c
@@ -509,8 +509,8 @@ tb_xdp_properties_changed_response(struc
 
 	memset(&res, 0, sizeof(res));
 	tb_xdp_fill_header(&res.hdr, route, sequence,
-			   PROPERTIES_CHANGED_RESPONSE, sizeof(res));
-	return __tb_xdomain_response(ctl, &res, sizeof(res),
+			   PROPERTIES_CHANGED_RESPONSE, sizeof(res.hdr));
+	return __tb_xdomain_response(ctl, &res.hdr, sizeof(res.hdr),
 				     TB_CFG_PKG_XDOMAIN_RESP);
 }
 


