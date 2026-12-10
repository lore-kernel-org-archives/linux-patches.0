Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912516;
	b=p1YGmCTo7qk7683usPEHSvPytYhXQj3vln7C4eJ7gpLwV/+NC4m4x/HgdtjYd+hehV5d
	 OQ3bbUT7oHiuRhcqYa0pfWYCh7FBMjMV5AJcB0l3JS5TUG4ICHX0vT2HVUFvnmuwg11eA
	 E9Qnirw7pWr26I2bb8tP7pTOBT3Dnx/McZv1DptVBjvymtsW+mYd7diZlThO6JABkCl25
	 uFN0p+oRy3BZDKlKw3dupn9j01FJL3ADLqmTUz3JOX7lQjNrt3v+bo+2ejMWgtxxtfPlq
	 Y/FoOqnEqCQDrcPXst/IQdxlwrEcrbMHe99MvrmGhdz8GRH/OyuEPlfAy1OrbXorYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dFmRbAX15o9cqg/5Pptx9HakoNoFJiEpcQPfD9W9j2k=;
	b=ar5gwCgh+BZzOS1cZSqGAUH1ASBHmHk7nXh6fJwXLoGjbN093N6bveW0Suuogkv8VWT/
	 y9P3EOTnJbfve+Dkj4cwtZ7F36RFGJ9FcA3mde5sX5GCVOAIJqoNGKtWcnpgEKsGEk01G
	 wbwcb+zJGhiimfTVkJk1O6W8Mi+8AtzmIuj8Z6rlGVtu25fWNuioLaUFamZWc/BrOuS4C
	 FlzmmfdJJAhm1ZFQTOeCKdte3qPFIq8IBnpWWb86n+/ZMBn6U0wigUncg2zX04OZbPMOi
	 Kt6Uyr8TYS0KUaRL/lUOvMJXBS9wCPhvvHgtuGCYOLJHO+HWTgaqpb+PG9nZRPbMWFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xC+4ce12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7416C60A3823;
	Thu, 10 Dec 2026 14:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xC+4ce12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922221F00ACB;
	Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912516;
	bh=dFmRbAX15o9cqg/5Pptx9HakoNoFJiEpcQPfD9W9j2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xC+4ce12OkgZzzN406pziEmaSAEEFUAkM+QmqxaTkOBl43pwNYi+BUs4A4/ENTBoH
	 9ZFrnlLidmLMSX+8pGhwf8edZSML3BovBav/xRKLZQAAF2cooaJDmIbS8QlilXtC1Q
	 6YA569cr3MUmFjoAooCqGPEO59spBhSx2J5yHo+k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 312/588] lib/buildid: Check FMODE_READ before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:24 +0100
Message-ID: <20261210134040.044156981@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit cb634df2b91e1f9c9ee476458b2757ca31188cc9 ]

freader_fetch() hits the WARN_ON_ONCE() in __kernel_read() if a sleepable
program reads a file dynptr whose file is not open for reading.

__kernel_read() expects its caller to check FMODE_READ: without the flag
it warns and returns -EINVAL. The sleepable branch of freader_fetch()
passes r->file to it and doesn't check f_mode. Neither does
bpf_dynptr_from_file(), which sets up a freader for any file the program
passes in.

The fix used here is to check FMODE_READ in freader_fetch() and fail the
fetch.

Fixes: 777a8560fd29 ("lib/buildid: use __kernel_read() for sleepable context")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-2-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/buildid.c b/lib/buildid.c
index 015a1f9d2b48b..123faf1257d68 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -120,6 +120,12 @@ static const void *freader_fetch(struct freader *r, loff_t file_off, size_t sz)
 	if (r->may_fault) {
 		ssize_t ret;
 
+		/* __kernel_read() warns if the file is not open for reading */
+		if (!(r->file->f_mode & FMODE_READ)) {
+			r->err = -EINVAL;
+			return NULL;
+		}
+
 		ret = __kernel_read(r->file, r->buf, sz, &file_off);
 		if (ret != sz) {
 			r->err = (ret < 0) ? ret : -EIO;
-- 
2.53.0



