Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435644;
	b=WzjpiV1DLw5e80d62sd8JekO/eOsU3FZ2V68oAzRBjE7i//613vnPZ93anEIEyTdmjJB
	 UvZjPcSujZNtFNpbOmw71Tsw6b9s37bbHrDDGcBphS81JUQYQkVk09WGR6R8AZd/dEODo
	 mTF9qU1UfAtzrzvbW7Arj5khNLWKBVIjPGm9jY5x5gVaIcHZVq34Yny8g1djZWSRR+2fA
	 9YQbV4Rywjd563mrN8pZ89DlbmgQi2ZVIgyvMMWZD1VX0Z/GJpBeIVwywJIVo5LQY/1eq
	 zlUj8sXGTbQHu7Izyr0+FOD0WhYvK6iBIgEQHdXeAJhQ+YuG6n+SvNFx6P58d0WIwEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GfLkj5B+bjvXy7+jPRa/+jBc91gOwwpv987yvSocSJY=;
	b=T3+QKbNCq/6y3HoU1+MEosXM6ZE/f/k5gA/U9M666pc1nt+Zp587SxdfAAZ3UxIG5imy
	 +SZ4E1udWBj3u5HUD3penEYuJ4AFEFLr6gno/GCFIGdpV5edNWs9pWGt3/G5vPqdZ52UN
	 hMUTHi3qry6cL0cxW/BX6wJGqLHdtt8eb9LSnLuDn5916tGcQLR9CTTLx+n81tF4OD0Ij
	 /dhqwipWQWUA1XshgimxLQkgYlQVEyNRIqc/PTuF6/Zpriolqz1Aq8bXvC6k9hIxcyfRO
	 x05b3m91+VQ9Y20sGaqz86lNzpoan/WgT7AT/bICFxW9jOUsl0RJBdOw+x5TJHDv1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="f80E/Eqk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B6D606A31D;
	Wed, 16 Dec 2026 15:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f80E/Eqk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDFDD1F00936;
	Wed, 16 Dec 2026 15:40:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435644;
	bh=GfLkj5B+bjvXy7+jPRa/+jBc91gOwwpv987yvSocSJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f80E/Eqkjvtcjlx0LZmtMiVhrCSect5S3kUAIt/cV+hO5YJ4zC6ytviCHMbQEdR8T
	 5n16nWrnmSp5Rh9MzUef2TvY0hbhAyLdQsprr92XLCkoh4ceCQ1zOMoqARhTAdiCy9
	 ueXtg7+BG2f/vLwJGM+ZuIMmFllEBA7ycjdxrmHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	JaeGwon Go <ceo@logictree.app>,
	Mika Westerberg <mika.westerberg@linux.intel.com>
Subject: [PATCH 7.3 0772/1124] thunderbolt: Send header-only XDomain properties changed response
Date: Wed, 16 Dec 2026 15:48:33 +0100
Message-ID: <20261216145402.145391300@linuxfoundation.org>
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
 


