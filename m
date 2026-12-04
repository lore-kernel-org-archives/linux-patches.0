Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384205;
	b=mJpFKMBhb15BDePtSNL0042miWZhoskfxXEkaQ2x6ShkrnvoIK+rv2vGZzkRMlpKhX7/
	 HrfZuXfw/JnCKnZ33sGnv6QA+YtUQ6BKeqEuE3d4vY5ClpPuREE8Lzyurd3ChtN9Za1jq
	 iGiUnjOlkGODopm+nk80DJR0SMZ7oT0iQVqTKncBPK1B5uoM4M9Kiq9z63ZgebtUO2ldv
	 mFvAP0khRKpFVuenFuogkzJLJWSFm/b87gKEnxv8mnsnXAiYMQOtf1/YHGxMLom2w9pbY
	 iq/jHkGPdpkQhbtNVdY2DP8wqL88StUEP9L+EXVDtCMHTwCInzPscJNIBakay0By0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384205;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjVqrHrTU94GMG+mw2wvwuGZpRmj5SEzCuQ9dEF6eb0=;
	b=GUxxl+pj49cVmdJW0NiH5w2V97zsaNs0HXxSfJFTN8oOWu+2MvwVyeFCPOP1PVoHW90k
	 G4w1AgBkGtffaejnLELWtn7PGsByTpAc9Fs7kJlgGPIZcR/mNNnk0KqHdiZ4L1dVZS9em
	 K0TCLGXwASJqC+l0OWHFq/JjCLJjW3TewXCbA2i8veCI9fxo2a/LU/811Gx8XBGSUxQG6
	 EfoCaiGgjCFuY086mrM6kP8UgxFj+NBqZr2qAVfYoBc+4XpC2mvbDFLXoxIBxhWkGc+UM
	 y6CIn0Ts2v5421qRAW/+eba5J4Sl8jYOcGbIX9aYAB+nHv5f+T8wj9UVtNs1L4/cQWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOXBsszE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDB0606A322;
	Fri,  4 Dec 2026 11:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LOXBsszE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69AB21F00897;
	Fri,  4 Dec 2026 11:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384204;
	bh=RjVqrHrTU94GMG+mw2wvwuGZpRmj5SEzCuQ9dEF6eb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LOXBsszEvx86+F3GzSMmR+s/11K9iTdblUuQ5zePb6V93i5Fbl6afQytvsMK8jVMp
	 xkrUX0c7n8vM1MowB4jLQFFbzPzo/cYXbtakQHZ0gYi3AcMZQX/oPOctYaqBktIhNp
	 Kw+Zmy1Cskd0UJpDhXnXevuvXtcEHzQMCIis2C9c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 504/555] tracing: Take trace_access_lock() in tracing_buffers_ioctl()
Date: Fri,  4 Dec 2026 19:09:07 +0900
Message-ID: <20261204100628.110858266@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 2891516d90b4dc9d41aa55fde08882e40c7c0336 upstream.

tracing_buffers_ioctl() calls ring_buffer_map_get_reader() without
trace_access_lock, breaking concurrent readers. Take trace_access_lock()
around ring_buffer_map_get_reader(), matching the other consuming
readers.

Cc: stable@vger.kernel.org
Fixes: cf9f0f7c4c5b ("tracing: Allow user-space mapping of the ring-buffer")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/all/179485165154.2547186.6129837870360499372@gmail.com/
Link: https://patch.msgid.link/20261117082932.3441173-1-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -8192,8 +8192,12 @@ static long tracing_buffers_ioctl(struct
 				return err;
 		}
 
-		return ring_buffer_map_get_reader(iter->array_buffer->buffer,
-						  iter->cpu_file);
+		trace_access_lock(iter->cpu_file);
+		err = ring_buffer_map_get_reader(iter->array_buffer->buffer,
+						 iter->cpu_file);
+		trace_access_unlock(iter->cpu_file);
+
+		return err;
 	} else if (cmd) {
 		return -ENOTTY;
 	}


