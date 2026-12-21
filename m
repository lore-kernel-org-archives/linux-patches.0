Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869219;
	b=UmUpiTIpc3VQgDvRpLeAMKTIMOyvuKGrsWRQKyPRquI9jO610cxNNDPiLwunUqX9DK8x
	 JZYcYf51XGzVA4PsKjXOCCg4brfLThc+hH7MRaj00O/KKf3klUz4ae/WkEQQYotCpTvOC
	 UP/I2LycW6CdX/lFF53PY5Is4OhpYgnB0Hb0IRH+B4q5NOsNW6fFuspLu1ZdmvYS7PJlz
	 W18ugKjiXUh83w0zLvtFhUmR4F8RC11DRrHelTR/JbciIAvZQkHZ6VIH8nwzEb4mvd/l+
	 Z92+dqu977lg0C+FmRBFMpDtzleRtm1UoKSO2ZfSBzCnpooki9O0Owurxuuy03gT9DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b+IKSrpcsz6juSrwyocJdqgfbr/hIxSprWXyeERlZDM=;
	b=hM8CvFmFsi2s75B2f8kJO/IFoEuuuuSV/nzAnIDYd4NjW0lrYI5A+maPAjeSZWfl5XK+
	 9lWuxV0L8gfN+CuDQ/y8VJvUOt/m0TrExiQU6s2g8BQkd30D/CTCN+rd29/15PouWqWQY
	 nSMYOKmRRxsNwyWNFwgiNWRaSwlr2WjZEohJlkH6yvVvjSZWGeaN67R+T7EgFaQ3W79+9
	 N6G3e4oj6JQnfgLtbQwJWhISSpi4U166akmoSU6HKI9ku6lnJcoa7jajHZo8V3xTqyxbT
	 m4kOr+RVoGWEi6rg7gduNRkOEI5ITX5l7Vfe9ntCVPtHaedpAJe0+NAYp/RBWfdWCNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbC4YtUQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C96A8606A31A;
	Mon, 21 Dec 2026 16:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HbC4YtUQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320BC1F000D9;
	Mon, 21 Dec 2026 16:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869219;
	bh=b+IKSrpcsz6juSrwyocJdqgfbr/hIxSprWXyeERlZDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HbC4YtUQS18Jgsh0QfIHGDqncS53UlkOffwUJwIEcwStjHD1vlpsUpBmFOjYaV+lN
	 Aq2eRKdWNg/jwdGX6b8VKiNbAWz8BZdXSnFt+RgjUAwu9y+cpYI5jOrLgsnOuHUPkL
	 Kta025mseJOBUBZHUtiELM+b7xeBOkfbrqnMiHto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 307/359] iomap: dont report -EINTR from direct I/O to fserror
Date: Mon, 21 Dec 2026 16:53:27 +0100
Message-ID: <20261221155113.169469788@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 03a9d4a57462b8097e9746eb32ef60ad4ab353a0 ]

iomap reports a false I/O error to fanotify if a task is killed during
direct I/O.

GUP returns -EINTR instead of faulting in a killed task's buffer, and
iomap_dio_complete() reports that like a real failure.

The fix used here is to add -EINTR to the errors that direct I/O doesn't
report.

Fixes: a9d573ee88af ("iomap: report file I/O errors to the VFS")
Signed-off-by: Chris Mason <mason@kernel.org>
Link: https://patch.msgid.link/20261214091555.2643-1-mason@kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index c327dab2465bc..e3081ea3bee32 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -94,8 +94,9 @@ static inline bool should_report_dio_fserror(int error)
 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:
-		/* don't send fsnotify for success or magic retry codes */
+		/* don't send fsnotify for success, signals or retry codes */
 		return false;
 	default:
 		return true;
-- 
2.53.0



