Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913896;
	b=V6Q5o9BQaoouIr50nwEQOmCZfa2IARYaPh5+INBXfA+of1g4N8fIXoQud4ENeNDPFfC/
	 tjdvYjm8BMBskudRnXeNp68w+ytYBK33a8D5HAben7l7kY+FCKgA+td9BRTTzExfts7dQ
	 ++y5TdSdwcBN6VoaRf3dlhUTcybIJ5QXWwb51wH//V8ZJephv0OQKS56iavImfrylV0Iq
	 lSVVfPYy6eu8TI3lH4nQjRiowfF1q0mrC0RFgKVtZcCIloWgZypkOizXuk7CH1nF+BKmM
	 oqxuKydS5jLG6wKiaCeRL6TJmP3E4iqbQstaAIEEkPB/2iOpCdAfSlnbkAon7j3kLEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ue5XnXlFYcmtPlRkhe/52kUXbb1qmhGjR94iAzTQah0=;
	b=Oa5+cDTsQWEbWOjehKraTB0BuV5OkM7M5jGx3sjwpBMAavr5OGUdwPcof5hQfH/DpIbd
	 XsDYdvUamU+1/hPkmVRN2421CSmwfp2+YLuSOAF87g2G1HQObA/Lmdg8KSQKXUtZ0jrGm
	 cFzKxDcYrotdS84Cu0HtIDU9LjlOwejrYtjLMRqZnPnTXntKGmOPIh7TmctUPHCap7Zd9
	 l1Sl4z5j151xiQGnhZVo/2uaimV8SMkesWksLoiupSJjdUF7WKJ7FIpr02fr9iw453ZVG
	 NTA2dD31zM0lmx1rrD+YnUcqUhOKALOE9VcH5m9sOf48cynK6AboeruxocNIPuIPviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F55mNGWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C42F606A31A;
	Thu, 10 Dec 2026 14:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F55mNGWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C401F0092B;
	Thu, 10 Dec 2026 14:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913896;
	bh=ue5XnXlFYcmtPlRkhe/52kUXbb1qmhGjR94iAzTQah0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F55mNGWwLxUvsYA9RgLJ/cD7RTVPACyFf5LxV2j6VygR8S7GYntpafbOYt7U5BlKS
	 Jvgx4K5p6uqxrxLv6z8N1W2mxo5EWJQ0rHuhThFUnD4lixJl4Gy2gcwcfxhpKuwhkQ
	 K3Xc1cf+sANp1D/ziKaNNyjLCFNKToJDLwg+kIS4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 057/592] rose: count the length byte when checking the facilities length
Date: Thu, 10 Dec 2026 14:32:08 +0100
Message-ID: <20261210134033.804767260@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

Both callers pass rose_parse_facilities() a pointer to the facilities
length byte and packet_len = skb->len - ROSE_CALL_REQ_FACILITIES_OFF,
which counts that length byte too. At most packet_len - 1 bytes of
facilities can follow it, but the check only rejects

	facilities_len > packet_len

so a length equal to packet_len is accepted, and the parsers are
allowed one byte past the end of the skb data. A CALL REQUEST with
facilities "03 00 F6" and nothing after them, for instance, is
accepted although its last byte is missing.

Reject facilities_len >= packet_len.

Tested in user space with AddressSanitizer, by building
rose_parse_facilities(), rose_parse_national() and rose_parse_ccitt()
unchanged: "04 00 00 01" in a 4 byte buffer was accepted after a read
past the buffer, and is now refused with no read. On 3 million random
facilities fields, compared with the code before the change, the only
different results are fields whose length byte equals packet_len.

Fixes: e0bccd315db0 ("rose: Add length checks to CALL_REQUEST parsing")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit b4451d3df3d2fc0194ede1656bd3246ef6c64b68)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/rose_subr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/rose/rose_subr.c b/net/rose/rose_subr.c
index eee86b4fd15b1..3f5effe7977f0 100644
--- a/net/rose/rose_subr.c
+++ b/net/rose/rose_subr.c
@@ -399,7 +399,8 @@ int rose_parse_facilities(unsigned char *p, unsigned packet_len,
 
 	facilities_len = *p++;
 
-	if (facilities_len == 0 || (unsigned int)facilities_len > packet_len)
+	/* packet_len counts the length byte itself */
+	if (facilities_len == 0 || (unsigned int)facilities_len >= packet_len)
 		return 0;
 
 	while (facilities_len >= 3 && *p == 0x00) {
-- 
2.53.0



