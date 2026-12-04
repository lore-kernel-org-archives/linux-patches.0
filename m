Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388181;
	b=PJoYIg70DRdyckiyL/rMtqPSXUINFqUjG1i6zgbRWTWtPxyAPT5odxt9ZDpCWTAv9f2t
	 ewFldPyjW7TtNfQdOk4f+hVBfJu8B02LcH76Es1LwEEJcNWOAzph7U/wvBSbnr1x8dIRp
	 UMJ0Zs6TboJg/pJuiqW/THArjjWr/sDtnXwhXfGwyThk1jVXUgYUiqsvk5AJ5/gjNJn2q
	 96YSTYUyWvHhHPvTZpzrZazYPj0uwUstw9fgDYLZM4CNRTjvkOY0i29YOmCx4IXN2JwRy
	 tFiuJ2lPSHXd6ouPd2R2xBqVBfhvKtpa262jeQfpg29sPLepzbB16rR7vllmoC/nxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dSJt6drydrlq3vGZl4AtfXuiKTI0ZFQerRRmxQjayj0=;
	b=GbSIr6LFczrd9ywcdvyHq1S4EZ7HdjfA/d3tAaMzyyZNx/lOBxFWCq7CLgpN2pkagz2f
	 2woxZNMDsHJNoFs+vYWncVm/w/GvxzUehIeAipoaVFb0+eq3g1SyiirTuaVqm8xqdzLAL
	 PMKvngkiGQFfGG11IixLPg3kAG3RaZeoSjN+RKqhlUU/0P/UW+6l00sghmrje6jhxwJYN
	 g/3cuuy9jvDmKSKLKwRBcMdqRypsPDQEwBVYFiL6w+fNFtdtFW3xZn4mAeeBe9haLFpUt
	 GXDU8uZWyYsl/HfOIcRAM5OI3DSz2y+xcybbgJSizKIDSkk+wi3uSNB9xwweTqw9qJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qA2aHMS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDC75606A322;
	Fri,  4 Dec 2026 12:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qA2aHMS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D57D1F000C2;
	Fri,  4 Dec 2026 12:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388180;
	bh=dSJt6drydrlq3vGZl4AtfXuiKTI0ZFQerRRmxQjayj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2qA2aHMSzPXiyCQha5hmobhI+pbqD3ekVT5q+PO62RRm2bjmoN8Lrbn9VPnJhaqDf
	 5C9pvCckx+QcyV6u2/vIboOaZqYvNaWxN4JER7xwdD2y7hD5rgHziQZri4fu4KqtRu
	 muhQs2AdTTPxsOnyTTflQQ6zXbUm2jTRgoV4pPuk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cheng Yongkang <teel4res@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.1 0515/1059] fs/proc: fix the write length returned by proc_sys_call_handler()
Date: Fri,  4 Dec 2026 19:00:46 +0900
Message-ID: <20261204100657.580499882@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

commit fbdc020ee1b82079102e493aaa7200de5f497a38 upstream.

proc_sys_call_handler() reads the write length from iov_iter_count() and
copies that many bytes from the iterator into kbuf.  A cgroup/sysctl BPF
program can replace the new value through bpf_sysctl_set_new_value() and
update count to the length of the replacement value.  The handler then
returns that adjusted count as the number of bytes written, even though
the iterator originally held a different number of bytes.

If the replacement value is longer than the original input, ->write_iter()
reports more bytes than the iterator held.  splice(2) passes that value to
iter_file_splice_write(), which subtracts it from the pipe length and
walks past the pipe head:

  Splice Exceeded! ret=7 tot=1 left=0
  Oops: general protection fault
  RIP: 0010:iter_file_splice_write+0xb6f/0x1170

The write path consumes at most the original iterator length in
copy_from_iter_full() before the BPF hook runs.  Return the smaller of the
adjusted and original counts on the write path, so an expanded BPF value
cannot exceed the iterator while a handler that reports a shorter parsed
length still produces a short write.  The read path keeps using the
adjusted count for copy_to_iter().

Fixes: 4e63acdff864 ("bpf: Introduce bpf_sysctl_{get,set}_new_value helpers")
Cc: stable@vger.kernel.org
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
Link: https://patch.msgid.link/179328314073.648427.7892850166511253762@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/proc/proc_sysctl.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/proc/proc_sysctl.c
+++ b/fs/proc/proc_sysctl.c
@@ -559,6 +559,8 @@ static ssize_t proc_sys_call_handler(str
 	struct ctl_table_header *head = grab_header(inode);
 	struct ctl_table *table = PROC_I(inode)->sysctl_entry;
 	size_t count = iov_iter_count(iter);
+	/* ->write_iter() must never report more than the iterator held */
+	size_t orig_count = count;
 	char *kbuf;
 	ssize_t error;
 
@@ -609,7 +611,8 @@ static ssize_t proc_sys_call_handler(str
 			goto out_free_buf;
 	}
 
-	error = count;
+	/* the write path consumed at most the original iterator length */
+	error = write ? min(count, orig_count) : count;
 out_free_buf:
 	kvfree(kbuf);
 out:


