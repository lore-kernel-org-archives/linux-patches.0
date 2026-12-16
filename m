Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442357;
	b=H1h5k4N3YNdvRPDMb0nWuU/IaQ1uOq3z0AspWNwEzD8BNcMCBoYbHEjmTj8FtpwssHuA
	 cYURj5rEIcHR8a7tveF4rkVA6ZBcrTOPLm226spf3YACL3DeXQWhjGzHhiD5jrITelO2z
	 UyN0nWTwqzz2ASTqz/ymNUPEGJas9cmmUmPIHsNM6sQsMmUUZIvFITZTw3CNtpxfgbbsc
	 hbylukpJ/G/owoKMBku3mHJW4mls67LvHv8NOPy/IygX/2JwDVn0+cIvrF0mFWbqeatQH
	 dVR4GHsSEfN415igrN/d0P8PZHlI9qPykRoNlcSfxLe+PYRY3F3Cj6TUUYEOrYIIJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZnRIK1Ttcwo5VAUOmAa+BgoAXqvjnrA5P9XVr82ovs=;
	b=s3fU/mCzVa+mZAtAY5nLBvInBydtVn4sSB6O4EGD/2Ha1mtESj8JhC34ZiBR/e8+SrH+
	 OgTCFo3QeZXs4p5yGb2EO0z2DlqwfPMIKkQ3H7oQfxzMgH70FRuaNIQ4IOBsCrQ8Tnv6M
	 cL64cPJT2Yp2CenaC0HXFAjRRFbTYX8NbxvZhBJzsrbhClf2NTB2U6VGFYi10MzEHFZ84
	 5/4hvcrLBUojcE6b0fbMgnrLhqBnPj83HqT7/4ev8uL66o7XOiV1wcAFtEhMl4A3ReP/R
	 I1ZMpUeTsqO9rQmQOJj0G9ExuSS6YcS061ZFz9cRrar6o16RPc9I4KR6p4rgJwf2IuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q9QP3gZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580A3606A31D;
	Wed, 16 Dec 2026 17:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q9QP3gZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05CF1F00936;
	Wed, 16 Dec 2026 17:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442357;
	bh=fZnRIK1Ttcwo5VAUOmAa+BgoAXqvjnrA5P9XVr82ovs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q9QP3gZAe66pwcuElccfais7ir4OuMf3s/JmbznuEhSM3tPgfp+f2x/qA6VXBfro0
	 iSeqQfd8y8rjjOahuloRax3u3bKDKuL7tUA3IqXAayfgypVmS7kIo5fQAHEv9UkA7M
	 d8mZ6DNiVTHwmWbGubsDH0FXGF6CuSN7uBTFQKsw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	wangqing <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.12 718/747] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Wed, 16 Dec 2026 15:53:08 +0100
Message-ID: <20261216145324.572498400@linuxfoundation.org>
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

From: wangqing <wangqing7171@gmail.com>

commit 5637dd68129a35e0935eda7e7989a86e6d17ff52 upstream.

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261202085312.3185133-1-wangqing7171@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1005,8 +1005,10 @@ static inline int perf_cgroup_connect(in
 		return PTR_ERR(css);
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;


