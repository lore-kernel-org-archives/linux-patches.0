Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914669;
	b=uOhzqCb2O2dyvbxT9H7hHtbzNrl/zmxn8rQ4UK21n1QJ6GVb6LG9iT1qI8CXicJSN3vo
	 Bd6ngX/5Z0tEf8k+I6ROZp3mFVPWDMBbYucOlf9OY90KYs4LNHzcwbg/InNujrL1Vtya1
	 xCvbC1tgm96NgR4n5EbioXccC0gcPTS0zXTt41kF5Sjsh2kopZzmRmitplnFRVZasztin
	 4dNlPzKqK+qmhrrGMuC4/E5sYVIK1gSw8/hsfBd+b7kILwQnLEkBzVm8I0CmlNfQnSgvX
	 vAvmbxIMpe4pclMy40YHHV+8Ay8j/fRziStPHBtM8IfDc1IqiYyZtqJCg1PjF5MfA6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=js2D+INZfpLPJeiL5x163Qxo5419+mIaNwUyIci3DUY=;
	b=XqnSqx9akvQ9G1UWqhlJ+4HLbLnraWiuJCkrZhvCFmzyWEAlG9LRJH9+9ZhWkm/nSX2g
	 9HKEGtrgZsM9U4fcCLx/ufyfW3hyJhsYsVKQMolliu2UzQoMUBNL4bnR0vVbWWVxAGSFZ
	 mhps8ybwspXAMs0/B15lD5+/wI1hPDCtlrTnJ5LM0r//VAaQUFHzRHvsx/M/+bzjZ2h9b
	 GtMoc6JYKCfvUu0oiMRkc7ohFWdl6e5KE7ERUBWdjr7iWQ27//4+Sxg++bi1QjVFkz2dW
	 Os8DtXTUr+PqaeizwCiysFLvjVY4wlbqFo4cmGXcdCVjOOvi0B/Ygt9ABpjQoOBGLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qurMch2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC10606A325;
	Thu, 10 Dec 2026 14:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qurMch2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B271F00A11;
	Thu, 10 Dec 2026 14:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914669;
	bh=js2D+INZfpLPJeiL5x163Qxo5419+mIaNwUyIci3DUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qurMch2amfPQ1umru4/tdJUR7WFnrA5/nW/RqJ8YwEc+BWaClE7sBWJ/AeHK208Ck
	 Nffb7ZUuLpavGzIQeyKaPg7aJoC2+oVtk1Nxrjmd4yZC1kiNmWnRavHvNtMLn0gipK
	 6eK32vHqsD0RxYDZoUwl7VkGWyOCq0qYNsy5pKq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 312/592] lib/buildid: Check FMODE_READ before __kernel_read()
Date: Thu, 10 Dec 2026 14:36:23 +0100
Message-ID: <20261210134040.332364471@linuxfoundation.org>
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



